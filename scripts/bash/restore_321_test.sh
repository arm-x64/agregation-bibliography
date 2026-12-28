#!/usr/bin/env bash
# Run from the repository root with a PostgreSQL 17 bin directory and a new scratch path.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGTZ=UTC
(cd dump && sha256sum -c agregation-enriched-2310-320.dump.sha256)
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test321
"$pg/pg_restore" -1 --no-owner --no-acl -d test321 dump/agregation-enriched-2310-320.dump
sql() {
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test321 -f "$1"
}
reference=dump/agregation-enriched-2310-320.fingerprints.txt
fingerprints=sql/diagnostics/reviewed_catalogue_fingerprints.sql
sql sql/diagnostics/verify_320_catalogue.sql
sql "$fingerprints" | cmp "$reference" -
sql sql/diagnostics/review_321_editions.sql > "$out/editions.txt"
apply=sql/data/321_analysis_topology.sql
undo=sql/data/321_analysis_topology_undo.sql
# A refused migration must fail for the intended reason and leave no partial writes.
expect_refusal() {
    local expected=$1 status=0 report="$out/refusal-${BASH_LINENO[0]}.txt"
    shift
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test321 "$@" 2> "$report" || status=$?
    [[ $status == 3 ]]
    grep -F "$expected" "$report"
}
export LC_ALL=C
expect_refusal '321: catalogue or edition mismatch' -v wrong_edition=on -f scripts/tests/321_reject.sql
expect_refusal 'Dependency would create a cycle:' -v wrong_edition=off -f scripts/tests/321_reject.sql
sql "$fingerprints" | cmp "$reference" -
sql sql/data/321_analysis_topology_preview.sql > "$out/preview.txt"
sql "$fingerprints" | cmp "$reference" -
sql "$apply" | tee "$out/applied.txt"
sort "$out/preview.txt" > "$out/sorted.txt"
sort "$out/applied.txt" | cmp "$out/sorted.txt" -
expect_refusal 'duplicate key value violates unique constraint' -f "$apply"
sql scripts/tests/321_dependency_cycles.sql
sql sql/10_validate_database.sql | tee "$out/validation.txt"
sql "$fingerprints" > "$out/after.txt"
grep -v '^dependency|' "$reference" > "$out/protected.txt"
grep -v '^dependency|' "$out/after.txt" | cmp "$out/protected.txt" -
sql "$undo"
sql "$fingerprints" | cmp "$reference" -
sql sql/diagnostics/verify_320_catalogue.sql
echo 'Preview, cycles, 22 protected fingerprints and 23 restored fingerprints OK'

# Test preservation of an unrelated row and refusal to overwrite later edits.
sql scripts/tests/321_undo_fixture.sql
sql "$fingerprints" > "$out/unrelated.txt"
sql "$apply" > "$out/replay.txt"
sql "$undo"
sql "$fingerprints" | cmp "$out/unrelated.txt" -
sql "$apply" > "$out/reapply.txt"
sql scripts/tests/321_edit_fixture.sql
sql "$fingerprints" > "$out/edited.txt"
expect_refusal '321: missing or edited dependency, undo cancelled' -f "$undo"
sql "$fingerprints" | cmp "$out/edited.txt" -
echo 'Unrelated row preserved and edited batch protected'
