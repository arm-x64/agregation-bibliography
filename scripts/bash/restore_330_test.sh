#!/usr/bin/env bash
# Run from the repository root as an unprivileged user. Keep the stopped test cluster.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55450 PGUSER=postgres PGTZ=UTC LC_ALL=C
name=agregation-enriched-2320-329
(cd dump && sha256sum -c "$name.dump.sha256")
"$pg/postgres" --version | grep -F ' 17.'
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
db=test330
"$pg/createdb" -T template0 "$db"
"$pg/pg_restore" -1 --no-owner --no-acl -d "$db" "dump/$name.dump"
sql() {
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$db" "$@"
}
baseline="dump/$name.fingerprints.txt"
fingerprints=sql/diagnostics/reviewed_catalogue_fingerprints.sql
apply=sql/data/330_study_paths.sql
undo=sql/data/330_study_paths_undo.sql
sql -f sql/diagnostics/verify_329_catalogue.sql
sql -f "$fingerprints" | cmp "$baseline" -
sql -f scripts/tests/327_dependency_cycles.sql | grep -Fx '80|6'
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql > "$out/audit.txt"
expect_refusal() {
    local label=$1 expected=$2 reference=$3 status=0
    shift 3
    sql "$@" 2> "$out/$label.txt" || status=$?
    [[ $status == 3 ]]
    grep -F "$expected" "$out/$label.txt"
    sql -f "$fingerprints" | cmp "$reference" -
}
reject() {
    expect_refusal "$1" "$2" "$baseline" -v prior=off -v edition=off -v reserve=off \
        -v source=off -v credit=off -v old=off -v disabled=off -v extra=off \
        -v "$1=on" -f scripts/tests/330_reject.sql
}
reject prior '330: missing or edited prior dependency'
for scenario in edition reserve source credit; do
    reject "$scenario" '329: missing or edited batch data'
done
reject old '330: catalogue or prerequisite edition mismatch'
reject disabled '330: expected graph 329 with active cycle protection'
reject extra '329: additional references to batch'

sql -f sql/data/330_study_paths_preview.sql | sort > "$out/preview.txt"
sql -f "$fingerprints" | cmp "$baseline" -
sql -f "$apply" | sort | tee "$out/applied.txt" | cmp "$out/preview.txt" -
[[ $(wc -l < "$out/applied.txt") == 6 ]]
sql -f scripts/tests/330_dependency_cycles.sql | grep -Fx '90|6'
sql -f sql/10_validate_database.sql | tee "$out/validation.txt"
grep -Fx '2320|38|19|2288|3092|0' "$out/validation.txt"
[[ $(wc -l < "$out/validation.txt") == 4 ]]
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql | cmp "$out/audit.txt" -
after="$out/330.fingerprints"
sql -f "$fingerprints" > "$after"
grep -v '^dependency|' "$baseline" > "$out/protected.txt"
[[ $(wc -l < "$out/protected.txt") == 22 ]]
grep -v '^dependency|' "$after" | cmp "$out/protected.txt" -
grep '^dependency|38|' "$after"
expect_refusal repeat '329: additional references to batch' "$after" -f "$apply"
sql -f "$undo"
sql -f "$fingerprints" | cmp "$baseline" -
sql -f sql/diagnostics/verify_329_catalogue.sql
cancel='330: missing or edited dependency, undo cancelled'
expect_refusal absent "$cancel" "$baseline" -f "$undo"
sql -f "$apply" | sort | cmp "$out/applied.txt" -
sql -f "$fingerprints" | cmp "$after" -
echo 'Preview, application, protected data, undo and replay OK'

# Exercise later changes only on separate copies of the migrated database.
for change in note kind missing; do
    db="refuse_$change"
    "$pg/createdb" -T test330 "$db"
    sql -v kind=off -v missing=off -v "$change=on" -f scripts/tests/330_undo_fixture.sql
    changed="$out/$change.fingerprints"
    sql -f "$fingerprints" > "$changed"
    expect_refusal "undo-$change" "$cancel" "$changed" -f "$undo"
done
db=later330
"$pg/createdb" -T test330 "$db"
sql -f scripts/tests/321_undo_fixture.sql -f "$undo"
sql -f "$fingerprints" > "$out/unrelated.txt"
db=control329
"$pg/createdb" -T template0 "$db"
"$pg/pg_restore" -1 --no-owner --no-acl -d "$db" "dump/$name.dump"
sql -f scripts/tests/321_undo_fixture.sql
sql -f "$fingerprints" | cmp "$out/unrelated.txt" -
echo 'Unrelated row preserved, edited and incomplete batches protected'
