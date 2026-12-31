#!/usr/bin/env bash
# From the repository root. Retain reports and the stopped private PostgreSQL 17 cluster.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55447 PGUSER=postgres PGTZ=UTC LC_ALL=C
name=agregation-enriched-2316-326
(cd dump && sha256sum -c "$name.dump.sha256")
"$pg/postgres" --version
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test327
"$pg/pg_restore" -1 --no-owner --no-acl -d test327 "dump/$name.dump"
sql() {
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test327 "$@"
}
baseline="dump/$name.fingerprints.txt"
fingerprints=sql/diagnostics/reviewed_catalogue_fingerprints.sql
apply=sql/data/327_study_paths.sql
undo=sql/data/327_study_paths_undo.sql
sql -f sql/diagnostics/verify_326_catalogue.sql
if [[ ${3:-} != --export ]]; then
    sql -f scripts/tests/325_dependency_cycles.sql | grep -Fx '68|6'
fi
sql -f "$fingerprints" | cmp "$baseline" -
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql > "$out/audit.txt"
grep -Fx '2316|3088|3217|564|1236|1214|3876' "$out/audit.txt"

# Never run rejection fixtures against the export source.
if [[ ${3:-} == --export ]]; then
    name=agregation-enriched-2316-327
    sql -f "$apply" > "$out/applied.txt"
    [[ $(wc -l < "$out/applied.txt") == 8 ]]
    sql -f "$fingerprints" > "$out/$name.fingerprints.txt"
    grep -v '^dependency|' "$baseline" > "$out/protected.txt"
    [[ $(wc -l < "$out/protected.txt") == 22 ]]
    grep -v '^dependency|' "$out/$name.fingerprints.txt" | cmp "$out/protected.txt" -
    grep -Fx 'dependency|32|10ce3d2171857c37d9af3f6af188c7e8' "$out/$name.fingerprints.txt"
    "$pg/pg_dump" -Fc --no-owner --no-acl -d test327 -f "$out/$name.dump"
    (cd "$out" && sha256sum "$name.dump" > "$name.dump.sha256")

    verify_archive() {
        local db=$1 dir=$2
        local -a restored=("$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$db")
        (cd "$dir" && sha256sum "$name.dump" | cmp "$name.dump.sha256" -)
        "$pg/createdb" -T template0 "$db"
        "$pg/pg_restore" -1 --no-owner --no-acl -d "$db" "$dir/$name.dump"
        "${restored[@]}" -f "$fingerprints" > "$out/$db.txt"
        cmp "$dir/$name.fingerprints.txt" "$out/$db.txt"
        cmp "$out/$name.fingerprints.txt" "$out/$db.txt"
        "${restored[@]}" -f sql/diagnostics/audit_metadata_final_checkpoint.sql | cmp "$out/audit.txt" -
        "${restored[@]}" -f sql/10_validate_database.sql > "$out/$db.validation"
        grep -Fx '2316|32|14|2288|3088|0' "$out/$db.validation"
        [[ $(wc -l < "$out/$db.validation") == 4 ]]
        "${restored[@]}" -f scripts/tests/327_dependency_cycles.sql | grep -Fx '80|6'
        "${restored[@]}" -f "$undo"
        "${restored[@]}" -f sql/diagnostics/verify_326_catalogue.sql
        "${restored[@]}" -f "$fingerprints" | cmp "$baseline" -
        echo "$db: validation, graph, fingerprints and undo OK"
    }
    verify_archive restored327 "$out"
    if [[ -e dump/$name.dump || -e dump/$name.dump.sha256 || -e dump/$name.fingerprints.txt ]]; then
        verify_archive published327 dump
    fi
    exit 0
fi

expect_refusal() {
    local label=$1 expected=$2 reference=$3 status=0
    shift 3
    sql "$@" 2> "$out/$label.txt" || status=$?
    [[ $status == 3 ]]
    grep -F "$expected" "$out/$label.txt"
    sql -f "$fingerprints" | cmp "$reference" -
}
reject_apply() {
    expect_refusal "$1" "$2" "$baseline" -v prior=off -v edition=off -v isbn=off \
        -v source=off -v conflict=off -v disabled=off -v cycle=off -v "$1=on" \
        -f scripts/tests/327_reject.sql
}
duplicate='duplicate key value violates unique constraint'
reject_apply prior '327: missing or edited step 321-325'
reject_apply edition '327: catalogue or edition mismatch'
reject_apply isbn '327: catalogue or edition mismatch'
reject_apply source '327: missing or inconsistent 326 source'
reject_apply conflict "$duplicate"
reject_apply disabled '327: expected PostgreSQL 17 with active cycle protection'
reject_apply cycle 'Dependency would create a cycle:'

sql -f sql/data/327_study_paths_preview.sql | sort > "$out/preview.txt"
sql -f "$fingerprints" | cmp "$baseline" -
sql -f "$apply" | sort | tee "$out/applied.txt" | cmp "$out/preview.txt" -
[[ $(wc -l < "$out/applied.txt") == 8 ]]
sql -f scripts/tests/327_dependency_cycles.sql | grep -Fx '80|6'
sql -f sql/10_validate_database.sql | tee "$out/validation.txt"
grep -Fx '2316|32|14|2288|3088|0' "$out/validation.txt"
[[ $(wc -l < "$out/validation.txt") == 4 ]]
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql | cmp "$out/audit.txt" -
after="$out/327.fingerprints"
sql -f "$fingerprints" > "$after"
grep -v '^dependency|' "$baseline" > "$out/protected.txt"
[[ $(wc -l < "$out/protected.txt") == 22 ]]
grep -v '^dependency|' "$after" | cmp "$out/protected.txt" -
grep '^dependency|32|' "$after"
expect_refusal repeat "$duplicate" "$after" -f "$apply"
sql -f "$undo"
sql -f "$fingerprints" | cmp "$baseline" -
sql -f sql/diagnostics/verify_326_catalogue.sql
cancel='327: missing or edited dependency, undo cancelled'
expect_refusal absent "$cancel" "$baseline" -f "$undo"
sql -f "$apply" | sort | cmp "$out/applied.txt" -
sql -f "$fingerprints" | cmp "$after" -
sql -f "$undo"
echo 'Preview, application, protected data, undo and replay OK'

sql -f scripts/tests/321_undo_fixture.sql
sql -f "$fingerprints" > "$out/unrelated.txt"
sql -f "$apply" -f "$undo" > "$out/replay.txt"
sql -f "$fingerprints" | cmp "$out/unrelated.txt" -
sql -f "$apply" >> "$out/replay.txt"
for missing in off on; do
    sql -v missing="$missing" -f scripts/tests/327_undo_fixture.sql
    changed="$out/changed-$missing.fingerprints"
    sql -f "$fingerprints" > "$changed"
    expect_refusal "undo-$missing" "$cancel" "$changed" -f "$undo"
done
echo 'Unrelated row preserved, edited and incomplete batches protected'
