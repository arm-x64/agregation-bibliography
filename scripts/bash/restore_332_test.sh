#!/usr/bin/env bash
# Integrate the separately verified subject and graph decisions from the 331 dump.
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new isolated directory}")
mkdir "$out"
log=logs/metadata/332_execution.md
started=no
printf -- '- %s UTC — `bash %s %q %q` started, base %s.\n' "$(date -u '+%F %T')" "$0" "$pg" "$out" "$(git rev-parse HEAD)" >> "$log"
trap 'rc=$?; if [[ $started == yes ]]; then "$pg/pg_ctl" -D "$out/cluster" -m fast -w stop || rc=1; fi; printf -- "- %s UTC — integration exit %s. Reports retained in isolated scratch.\n" "$(date -u "+%F %T")" "$rc" >> "$log"; exit "$rc"' EXIT
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55455 PGUSER=postgres PGTZ=UTC LC_ALL=C
root=$(realpath "$pg/../../../../..")
export LD_LIBRARY_PATH="$root/usr/lib/x86_64-linux-gnu:${LD_LIBRARY_PATH:-}"
base=agregation-enriched-2320-331
name=agregation-enriched-2320-332
(cd dump && sha256sum -c "$base.dump.sha256")
"$pg/postgres" --version | grep ' 17\.'
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
share="$root/usr/share/postgresql/17"
"$pg/initdb" -D "$out/cluster" -L "$share" -U postgres --locale=C.utf8 --auth=scram-sha-256 --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/cluster" -l "$out/server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
started=yes
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test332
"$pg/pg_restore" -1 --no-owner --no-acl -d test332 "dump/$base.dump"
db=test332
sql() { "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$db" "$@"; }
fp=sql/diagnostics/reviewed_catalogue_fingerprints.sql
before="$out/before.txt"
subject_fp="$out/subjects.txt"
after="$out/$name.fingerprints.txt"
sql -f "$fp" > "$before"
cmp "dump/$base.fingerprints.txt" "$before"
sql -f scripts/tests/332_non_subjects.sql > "$out/unmodified.txt"
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql > "$out/audit.txt"
sql -f sql/data/332_subjects_preview.sql > "$out/subject-preview.txt"
sql -f "$fp" | cmp "$before" -
sql -f sql/data/332_subjects.sql > "$out/subject-apply.txt"
cmp "$out/subject-preview.txt" "$out/subject-apply.txt"
[[ $(wc -l < "$out/subject-apply.txt") == 347 ]]
sql -f scripts/tests/332_subjects.sql > "$out/subject-test.txt"
sql -f "$fp" > "$subject_fp"
grep -Ev '^(book|book_record)\|' "$before" | cmp <(grep -Ev '^(book|book_record)\|' "$subject_fp") -
sql -f sql/data/332_study_paths_preview.sql > "$out/graph-preview.txt"
sql -f "$fp" | cmp "$subject_fp" -
sql -f sql/data/332_study_paths.sql > "$out/graph-apply.txt"
cmp "$out/graph-preview.txt" "$out/graph-apply.txt"
sql -f scripts/tests/332_subjects.sql | cmp "$out/subject-test.txt" -
sql -f scripts/tests/332_combined.sql | tee "$out/combined.txt" | grep -Fx '2320|1095|1225|3221|46|104|6'
sql -f scripts/tests/332_dependency_cycles.sql > "$out/graph-test.txt"
sql -f scripts/tests/332_non_subjects.sql | cmp "$out/unmodified.txt" -
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql | cmp "$out/audit.txt" -
sql -f sql/10_validate_database.sql | tee "$out/validate.txt"
sql -f "$fp" > "$after"
grep -Ev '^(book|book_record|dependency)\|' "$before" > "$out/protected.txt"
[[ $(wc -l < "$out/protected.txt") == 20 ]]
grep -Ev '^(book|book_record|dependency)\|' "$after" | cmp "$out/protected.txt" -
grep -v '^dependency|' "$subject_fp" | cmp <(grep -v '^dependency|' "$after") -
# Reverse in dependency-then-subject order and replay all decisions.
sql -f sql/data/332_study_paths_undo.sql > "$out/graph-undo.txt"
sql -f "$fp" | cmp "$subject_fp" -
sql -f sql/data/332_subjects_undo.sql > "$out/subject-undo.txt"
sql -f "$fp" | cmp "$before" -
sql -f sql/data/332_subjects.sql | cmp "$out/subject-apply.txt" -
sql -f sql/data/332_study_paths.sql | cmp "$out/graph-apply.txt" -
sql -f "$fp" | cmp "$after" -
"$pg/pg_dump" -Fc --no-owner --no-acl -d "$db" -f "$out/$name.dump"
(cd "$out" && sha256sum "$name.dump" > "$name.dump.sha256" && sha256sum -c "$name.dump.sha256")
"$pg/createdb" -T template0 restored332
db=restored332
"$pg/pg_restore" -1 --no-owner --no-acl -d "$db" "$out/$name.dump"
sql -f "$fp" | cmp "$after" -
sql -f scripts/tests/332_subjects.sql | cmp "$out/subject-test.txt" -
sql -f scripts/tests/332_combined.sql | cmp "$out/combined.txt" -
sql -f scripts/tests/332_dependency_cycles.sql | cmp "$out/graph-test.txt" -
sql -f scripts/tests/332_non_subjects.sql | cmp "$out/unmodified.txt" -
sql -f sql/data/332_study_paths_undo.sql > "$out/restored_graph_undo.txt"
sql -f sql/data/332_subjects_undo.sql > "$out/restored_subject_undo.txt"
sql -f "$fp" | cmp "$before" -
printf -- '- Success: 347 classifications, 8 edges (46 total), 104 reachable, depth 6; 20 protected fingerprints, no changes to unreviewed fields, exact undo and replay, independent restore and undo to 331, all 23 fingerprints matched. SHA-256: %s.\n' "$(cat "$out/$name.dump.sha256")" >> "$log"
echo '332: combined validations and restoration passed'
