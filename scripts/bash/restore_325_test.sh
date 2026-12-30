#!/usr/bin/env bash
# From the repository root. Retain reports and the stopped private PostgreSQL 17 cluster.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55445 PGUSER=postgres PGTZ=UTC LC_ALL=C
python3 -B scripts/review/roadmap_differential_equations.py | tee "$out/topics.txt"
name=agregation-enriched-2310-324
(cd dump && sha256sum -c "$name.dump.sha256")
"$pg/postgres" --version
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test325
"$pg/pg_restore" -1 --no-owner --no-acl -d test325 "dump/$name.dump"
sql() {
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test325 "$@"
}
baseline="dump/$name.fingerprints.txt"
fingerprints=sql/diagnostics/reviewed_catalogue_fingerprints.sql
sql -f sql/diagnostics/verify_324_catalogue.sql
sql -f scripts/tests/324_dependency_cycles.sql | grep -Fx '53|5'
sql -f "$fingerprints" | cmp "$baseline" -
sql -f sql/diagnostics/review_325_editions.sql > "$out/editions.txt"
wc -l "$out/editions.txt"
if [[ ${3:-} == --review-only ]]; then exit 0; fi

apply=sql/data/325_differential_equations.sql
undo=sql/data/325_differential_equations_undo.sql
expect_refusal() {
    local expected=$1 status=0 report="$out/refusal-${BASH_LINENO[0]}-${missing:-na}.txt"
    shift
    sql "$@" 2> "$report" || status=$?
    [[ $status == 3 ]]
    grep -F "$expected" "$report"
    sql -f "$fingerprints" | cmp "$baseline" -
}

fixture=(-v prior=off -v edition=off -v isbn=off -v conflict=off -v disabled=off)
reject=scripts/tests/325_reject.sql
mismatch='325: catalogue or edition mismatch'
duplicate='duplicate key value violates unique constraint'
expect_refusal '325: missing or edited step 321-324' "${fixture[@]}" -v prior=on -f "$reject"
expect_refusal "$mismatch" "${fixture[@]}" -v edition=on -f "$reject"
expect_refusal "$mismatch" "${fixture[@]}" -v isbn=on -f "$reject"
expect_refusal "$duplicate" "${fixture[@]}" -v conflict=on -f "$reject"
expect_refusal '325: inactive cycle protection' "${fixture[@]}" -v disabled=on -f "$reject"
expect_refusal 'Dependency would create a cycle:' "${fixture[@]}" -f "$reject"

sql -f sql/data/325_differential_equations_preview.sql | sort > "$out/preview.txt"
sql -f "$fingerprints" | cmp "$baseline" -
sql -f "$apply" | sort | tee "$out/applied.txt" | cmp "$out/preview.txt" -
sql -f scripts/tests/325_dependency_cycles.sql | grep -Fx '68|6'
sql -f sql/10_validate_database.sql | tee "$out/validation.txt"
grep -Fx '2310|24|8|2288|3082|0' "$out/validation.txt"
[[ $(wc -l < "$out/validation.txt") == 4 ]]
reference="$baseline"
baseline="$out/325.fingerprints"
sql -f "$fingerprints" > "$baseline"
grep -v '^dependency|' "$reference" > "$out/protected.txt"
grep -v '^dependency|' "$baseline" | cmp "$out/protected.txt" -
[[ $(wc -l < "$out/protected.txt") == 22 ]]
[[ $(wc -l < "$baseline") == 23 ]]
grep -Fx 'dependency|24|92d447d70342d5400669474584950183' "$baseline"
expect_refusal "$duplicate" -f "$apply"

# Export the clean replay before undo and persistent fixture changes.
if [[ ${3:-} == --export ]]; then
    name=agregation-enriched-2310-325
    sql -f sql/diagnostics/verify_325_catalogue.sql
    sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql > "$out/audit.txt"
    sql -f sql/diagnostics/audit_reviewed_metadata.sql > "$out/metadata.txt"
    "$pg/pg_dump" -Fc --no-owner --no-acl -d test325 -f "$out/$name.dump"
    (cd "$out" && sha256sum "$name.dump" > "$name.dump.sha256" && sha256sum -c "$name.dump.sha256")

    verify_archive() {
        local db=$1 archive=$2 report=$3
        local -a restored=("$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$db")
        "$pg/createdb" -T template0 "$db"
        "$pg/pg_restore" --single-transaction --no-owner --no-acl -d "$db" "$archive"
        "${restored[@]}" -f sql/diagnostics/verify_325_catalogue.sql
        "${restored[@]}" -f scripts/tests/325_dependency_cycles.sql | grep -Fx '68|6'
        "${restored[@]}" -f sql/10_validate_database.sql | cmp "$out/validation.txt" -
        "${restored[@]}" -f sql/diagnostics/audit_metadata_final_checkpoint.sql | cmp "$out/audit.txt" -
        "${restored[@]}" -f sql/diagnostics/audit_reviewed_metadata.sql | cmp "$out/metadata.txt" -
        "${restored[@]}" -f "$fingerprints" > "$report"
        cmp "$baseline" "$report"
        echo "$db: validation, audits and fingerprints match the clean replay"
    }
    verify_archive restored325 "$out/$name.dump" "$out/$name.fingerprints.txt"

    # Allow an initial build, but never silently accept an incomplete release.
    if [[ -e dump/$name.dump || -e dump/$name.dump.sha256 || -e dump/$name.fingerprints.txt ]]; then
        (cd dump && sha256sum "$name.dump" | cmp "$name.dump.sha256" -)
        cat "dump/$name.dump.sha256"
        verify_archive published325 "dump/$name.dump" "$out/published325.fingerprints.txt"
        cmp "dump/$name.fingerprints.txt" "$out/published325.fingerprints.txt"
    fi
    cat "$out/audit.txt"
fi

sql -f "$undo"
sql -f "$fingerprints" | cmp "$reference" -
sql -f sql/diagnostics/verify_324_catalogue.sql
echo 'Protected fingerprints and rollback to 324 OK'

sql -f scripts/tests/321_undo_fixture.sql
sql -f "$fingerprints" > "$out/unrelated.txt"
sql -f "$apply" -f "$undo" >> "$out/replay.txt"
sql -f "$fingerprints" | cmp "$out/unrelated.txt" -
sql -f "$apply" >> "$out/replay.txt"
for missing in off on; do
    sql -v missing="$missing" -f scripts/tests/325_undo_fixture.sql
    baseline="$out/changed-$missing.fingerprints"
    sql -f "$fingerprints" > "$baseline"
    expect_refusal '325: missing or edited dependency, undo cancelled' -f "$undo"
done
echo 'Unrelated row preserved, edited and incomplete batches protected'
