#!/usr/bin/env bash
# From the repository root, against a fresh private PG17 cluster.
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new isolated directory}")
mkdir "$out"
log=logs/metadata/331_execution.md
started=no
printf -- '- %s UTC — `bash %s %q %q` started, base %s.\n' "$(date -u '+%F %T')" "$0" "$pg" "$out" "$(git rev-parse HEAD)" >> "$log"
trap 'rc=$?; if [[ $started == yes ]]; then "$pg/pg_ctl" -D "$out/cluster" -m fast -w stop || rc=1; fi; printf -- "- %s UTC — validation exit %s. Reports retained in isolated scratch.\n" "$(date -u "+%F %T")" "$rc" >> "$log"; exit "$rc"' EXIT
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55452 PGUSER=postgres PGTZ=UTC LC_ALL=C
root=$(realpath "$pg/../../../../..")
export LD_LIBRARY_PATH="$root/usr/lib/x86_64-linux-gnu:${LD_LIBRARY_PATH:-}"
base=agregation-enriched-2320-330
name=agregation-enriched-2320-331
(cd dump && sha256sum -c "$base.dump.sha256")
"$pg/postgres" --version | grep ' 17\.'
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
share="$root/usr/share/postgresql/17"
"$pg/initdb" -D "$out/cluster" -L "$share" -U postgres --locale=C.utf8 --auth=scram-sha-256 --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/cluster" -l "$out/server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
started=yes
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test331
"$pg/pg_restore" -1 --no-owner --no-acl -d test331 "dump/$base.dump"
db=test331
sql() { "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$db" "$@"; }
fp=sql/diagnostics/reviewed_catalogue_fingerprints.sql
apply=sql/data/331_subjects.sql
undo=sql/data/331_subjects_undo.sql
before="$out/before.txt"
after="$out/$name.fingerprints.txt"
reject() {
    local label=$1 expected=$2 reference=$3 status=0
    shift 3
    sql "$@" > "$out/$label.out" 2> "$out/$label.err" || status=$?
    [[ $status == 3 ]]
    grep -F "$expected" "$out/$label.err"
    sql -f "$fp" | cmp "$reference" -
}
sql -f "$fp" > "$before"
cmp "dump/$base.fingerprints.txt" "$before"
sql -f scripts/tests/331_non_subjects.sql > "$out/unmodified.txt"
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql > "$out/audit.txt"
reject identity '331: identity or provenance mismatch' "$before" -v identity=on -f scripts/tests/331_reject.sql
reject premature_undo '331: unexpected subject' "$before" -f "$undo"
sql -f sql/data/331_subjects_preview.sql > "$out/preview.txt"
sql -f "$fp" | cmp "$before" -
sql -f "$apply" > "$out/applied.txt"
cmp "$out/preview.txt" "$out/applied.txt"
[[ $(wc -l < "$out/applied.txt") == 70 ]]
sql -f scripts/tests/331_subjects.sql | tee "$out/subjects.txt"
sql -f scripts/tests/331_non_subjects.sql | cmp "$out/unmodified.txt" -
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql | cmp "$out/audit.txt" -
sql -f scripts/tests/330_dependency_cycles.sql | grep -Fx '90|6'
sql -f sql/10_validate_database.sql | tee "$out/validate.txt"
sql -f "$fp" > "$after"
grep -Ev '^(book|book_record)\|' "$before" > "$out/protected.txt"
[[ $(wc -l < "$out/protected.txt") == 21 ]]
grep -Ev '^(book|book_record)\|' "$after" | cmp "$out/protected.txt" -
reject repeat '331: expected checkpoint 330 counts' "$after" -f "$apply"
reject edited '331: unexpected subject' "$after" -v identity=off -f scripts/tests/331_reject.sql
sql -f "$undo" > "$out/undo.txt"
sql -f "$fp" | cmp "$before" -
sql -f "$apply" | cmp "$out/applied.txt" -
sql -f "$fp" | cmp "$after" -
"$pg/pg_dump" -Fc --no-owner --no-acl -d "$db" -f "$out/$name.dump"
(cd "$out" && sha256sum "$name.dump" > "$name.dump.sha256" && sha256sum -c "$name.dump.sha256")
"$pg/createdb" -T template0 restored331
db=restored331
"$pg/pg_restore" -1 --no-owner --no-acl -d "$db" "$out/$name.dump"
sql -f "$fp" | cmp "$after" -
sql -f scripts/tests/331_subjects.sql | cmp "$out/subjects.txt" -
sql -f scripts/tests/330_dependency_cycles.sql | grep -Fx '90|6'
sql -f "$undo" > "$out/restored_undo.txt"
sql -f "$fp" | cmp "$before" -
printf -- '- Success: 70 subjects; 21 protected fingerprints, all unmodified catalogue fields, 90 pairs/depth 6, 4 expected refusals, preview, undo, replay, exported archive restored, all 23 fingerprints matched, restored undo identical to 330. SHA-256: %s.\n' "$(cat "$out/$name.dump.sha256")" >> "$log"
echo '331: all validations and restoration passed'
