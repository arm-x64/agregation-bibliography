#!/usr/bin/env bash
# Restore 320 privately, inspect candidates and optionally test steps 321 + 322.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGTZ=UTC LC_ALL=C
(cd dump && sha256sum -c agregation-enriched-2310-320.dump.sha256)
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test322
"$pg/pg_restore" -1 --no-owner --no-acl -d test322 dump/agregation-enriched-2310-320.dump
sql() {
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test322 -f "$1"
}
reference=dump/agregation-enriched-2310-320.fingerprints.txt
fingerprints=sql/diagnostics/reviewed_catalogue_fingerprints.sql
sql sql/diagnostics/verify_320_catalogue.sql
sql "$fingerprints" | cmp "$reference" -
sql sql/diagnostics/review_322_editions.sql > "$out/editions.txt"
wc -l "$out/editions.txt"
if [[ ${3:-} == --review-only ]]; then exit 0; fi

apply=sql/data/322_algebra.sql
undo=sql/data/322_algebra_undo.sql
expect_refusal() {
    local expected=$1 status=0 report="$out/refusal-${BASH_LINENO[0]}.txt"
    shift
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test322 "$@" 2> "$report" || status=$?
    [[ $status == 3 ]]
    grep -F "$expected" "$report"
    sql "$fingerprints" | cmp "$baseline" -
}

baseline=$reference
expect_refusal '322: missing or edited step 321' -f "$apply"
sql sql/data/321_analysis_topology.sql > "$out/321.txt"
sql scripts/tests/321_dependency_cycles.sql
baseline="$out/321.fingerprints"
sql "$fingerprints" > "$baseline"
reject=scripts/tests/322_reject.sql
expect_refusal '322: catalogue or edition mismatch' -v wrong_edition=on -f "$reject"
expect_refusal '322: catalogue or edition mismatch' -v wrong_edition=off -v wrong_isbn=on -f "$reject"
expect_refusal 'duplicate key value violates unique constraint' \
    -v wrong_edition=off -v wrong_isbn=off -v conflict=on -f "$reject"
expect_refusal 'Dependency would create a cycle:' \
    -v wrong_edition=off -v wrong_isbn=off -v conflict=off -f "$reject"

sql sql/data/322_algebra_preview.sql > "$out/preview.txt"
sql "$fingerprints" | cmp "$baseline" -
sql "$apply" | tee "$out/applied.txt"
sort "$out/preview.txt" > "$out/sorted.txt"
sort "$out/applied.txt" | cmp "$out/sorted.txt" -
sql scripts/tests/322_dependency_cycles.sql
sql sql/10_validate_database.sql | tee "$out/validation.txt"
baseline="$out/322.fingerprints"
sql "$fingerprints" > "$baseline"
grep -v '^dependency|' "$reference" > "$out/protected.txt"
grep -v '^dependency|' "$baseline" | cmp "$out/protected.txt" -
expect_refusal 'duplicate key value violates unique constraint' -f "$apply"
sql "$undo"
sql "$fingerprints" | cmp "$out/321.fingerprints" -
sql sql/data/321_analysis_topology_undo.sql
sql "$fingerprints" | cmp "$reference" -
sql sql/diagnostics/verify_320_catalogue.sql
echo 'Combined graph, 22 protected fingerprints and 23 fingerprints at both rollback points OK'

sql sql/data/321_analysis_topology.sql > "$out/replay321.txt"
sql scripts/tests/321_undo_fixture.sql
sql "$fingerprints" > "$out/unrelated.txt"
sql "$apply" > "$out/replay.txt"
sql "$undo"
sql "$fingerprints" | cmp "$out/unrelated.txt" -
sql "$apply" > "$out/reapply.txt"
sql scripts/tests/322_undo_fixture.sql
baseline="$out/edited.txt"
sql "$fingerprints" > "$baseline"
expect_refusal '322: missing or edited dependency, undo cancelled' -f "$undo"
echo 'Unrelated row preserved and edited batch protected'
