#!/usr/bin/env bash
# One metadata lot, no graph or stock modifications: independently restore and publish.
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new isolated directory}")
mkdir "$out"
log=logs/metadata/366_execution.md
started=no
printf -- '- %s UTC — `bash %s %q %q` started, base %s.\n' "$(date -u '+%F %T')" "$0" "$pg" "$out" "$(git rev-parse HEAD)" >> "$log"
trap 'rc=$?; if [[ $started == yes ]]; then "$pg/pg_ctl" -D "$out/cluster" -m fast -w stop || rc=1; fi; printf -- "- %s UTC — publication validation exit %s. Reports retained in isolated scratch.\n" "$(date -u "+%F %T")" "$rc" >> "$log"; exit "$rc"' EXIT
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55485 PGUSER=postgres PGTZ=UTC LC_ALL=C
root=$(realpath "$pg/../../../../..")
export LD_LIBRARY_PATH="$root/usr/lib/x86_64-linux-gnu:${LD_LIBRARY_PATH:-}"
base=agregation-enriched-2320-365
name=agregation-enriched-2320-366
(cd dump && sha256sum -c "$base.dump.sha256")
"$pg/postgres" --version | grep ' 17\.'
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
share="$root/usr/share/postgresql/17"
"$pg/initdb" -D "$out/cluster" -L "$share" -U postgres --locale=C.utf8 --auth=scram-sha-256 --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/cluster" -l "$out/server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
started=yes
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test366
db=test366
"$pg/pg_restore" -1 --no-owner --no-acl -d "$db" "dump/$base.dump"
sql() { "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$db" "$@"; }
fp=sql/diagnostics/reviewed_catalogue_fingerprints.sql
before="$out/before.txt"
after="$out/$name.fingerprints.txt"
sql -f "$fp" > "$before"
cmp "dump/$base.fingerprints.txt" "$before"
sql -f scripts/tests/366_non_metadata.sql > "$out/unmodified.txt"
sql -f scripts/tests/337_subjects.sql > "$out/subjects.txt"
sql -f scripts/tests/338_dependency_cycles.sql > "$out/graph.txt"
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql > "$out/audit.txt"
sql -f sql/data/366_metadata_preview.sql > "$out/preview.txt"
sql -f "$fp" | cmp "$before" -
sql -f sql/data/366_metadata.sql > "$out/apply.txt"
cmp "$out/preview.txt" "$out/apply.txt"
sql -f scripts/tests/366_metadata.sql | tee "$out/metadata.txt"
sql -f scripts/tests/337_subjects.sql | cmp "$out/subjects.txt" -
sql -f scripts/tests/338_dependency_cycles.sql | cmp "$out/graph.txt" -
sql -f scripts/tests/366_non_metadata.sql | cmp "$out/unmodified.txt" -
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql | cmp "$out/audit.txt" -
sql -f sql/10_validate_database.sql | tee "$out/validate.txt"
sql -f "$fp" > "$after"
grep -Ev '^(book|book_record)\|' "$before" > "$out/protected.txt"
[[ $(wc -l < "$out/protected.txt") == 21 ]]
grep -Ev '^(book|book_record)\|' "$after" | cmp "$out/protected.txt" -
# Exact rollback and replay, followed by an independent archive restore.
sql -f sql/data/366_metadata_undo.sql > "$out/undo.txt"
sql -f "$fp" | cmp "$before" -
sql -f sql/data/366_metadata.sql | cmp "$out/apply.txt" -
sql -f "$fp" | cmp "$after" -
"$pg/pg_dump" -Fc --no-owner --no-acl -d "$db" -f "$out/$name.dump"
(cd "$out" && sha256sum "$name.dump" > "$name.dump.sha256" && sha256sum -c "$name.dump.sha256")
"$pg/createdb" -T template0 restored366
db=restored366
"$pg/pg_restore" -1 --no-owner --no-acl -d "$db" "$out/$name.dump"
sql -f "$fp" | cmp "$after" -
sql -f scripts/tests/366_metadata.sql | cmp "$out/metadata.txt" -
sql -f scripts/tests/337_subjects.sql | cmp "$out/subjects.txt" -
sql -f scripts/tests/338_dependency_cycles.sql | cmp "$out/graph.txt" -
sql -f scripts/tests/366_non_metadata.sql | cmp "$out/unmodified.txt" -
sql -f sql/data/366_metadata_undo.sql > "$out/restored_undo.txt"
sql -f "$fp" | cmp "$before" -
printf -- '- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 365, all 23 baseline fingerprints matched. SHA-256: %s.\n' "$(cat "$out/$name.dump.sha256")" >> "$log"
echo '366: metadata-only validations and restoration passed'
