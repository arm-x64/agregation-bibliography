#!/usr/bin/env bash
# From the repository root. Retain reports and the stopped private PostgreSQL 17 cluster.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55449 PGUSER=postgres PGTZ=UTC LC_ALL=C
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
"$pg/createdb" -T template0 test329
"$pg/pg_restore" -1 --no-owner --no-acl -d test329 "dump/$name.dump"
sql() {
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test329 "$@"
}
baseline="dump/$name.fingerprints.txt"
fingerprints=sql/diagnostics/reviewed_catalogue_fingerprints.sql
apply=sql/data/329_candidates.sql
undo=sql/data/329_candidates_undo.sql
sql -f sql/diagnostics/verify_326_catalogue.sql
sql -f "$fingerprints" | cmp "$baseline" -
sql -f sql/data/327_study_paths.sql > "$out/327.txt"
sql -f scripts/tests/327_dependency_cycles.sql | grep -Fx '80|6'
sql -f scripts/tests/328_subjects.sql > "$out/328.txt"
baseline="$out/328.fingerprints"
sql -f "$fingerprints" > "$baseline"
grep -Fx 'dependency|32|10ce3d2171857c37d9af3f6af188c7e8' "$baseline"

fixture=(-v apply=off -v source=off -v missing=off -v extra=off -v shared=off -v edge=off)
expect_refusal() {
    local label=$1 expected=$2 reference=$3 status=0
    shift 3
    sql "$@" 2> "$out/$label.txt" || status=$?
    [[ $status == 3 ]]
    grep -F "$expected" "$out/$label.txt"
    sql -f "$fingerprints" | cmp "$reference" -
}
reject=scripts/tests/329_reject.sql
expect_refusal isbn '329: ISBN already present' "$baseline" "${fixture[@]}" -v apply=on -f "$reject"
sql -f sql/data/329_candidates_preview.sql > "$out/preview.txt"
sql -f "$fingerprints" | cmp "$baseline" -
sql -f scripts/tests/329_apply.sql | tee "$out/applied.txt" | cmp "$out/preview.txt" -
cat "$out/applied.txt"
sql -f scripts/tests/329_sources.sql | python3 -B scripts/tests/329_sources.py
sql -f sql/10_validate_database.sql | tee "$out/validation.txt"
grep -Fx '2320|32|14|2292|3092|0' "$out/validation.txt"
[[ $(wc -l < "$out/validation.txt") == 4 ]]
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql | tee "$out/audit.txt"
grep -Fx '2320|3092|3221|564|1236|1222|3884' "$out/audit.txt"
sql -f scripts/tests/327_dependency_cycles.sql | grep -Fx '80|6'
after="$out/after.txt"
sql -f "$fingerprints" > "$after"
changed='^(authors|authors_author_id_seq|book|book_author|book_book_id_seq|book_record|book_source|import_batch|import_row)\|'
grep -Ev "$changed" "$baseline" > "$out/protected.txt"
grep -Ev "$changed" "$after" | cmp "$out/protected.txt" -
[[ $(wc -l < "$out/protected.txt") == 14 ]]

if [[ ${3:-} == --export ]]; then
    name=agregation-enriched-2320-329
    sql -f sql/diagnostics/verify_329_catalogue.sql
    "$pg/pg_dump" -Fc --no-owner --no-acl -d test329 -f "$out/$name.dump"
    (cd "$out" && sha256sum "$name.dump" > "$name.dump.sha256")
    cp "$after" "$out/$name.fingerprints.txt"
    verify_archive() {
        local db=$1 dir=$2
        local -a restored=("$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$db")
        (cd "$dir" && sha256sum "$name.dump" | cmp "$name.dump.sha256" -)
        "$pg/createdb" -T template0 "$db"
        "$pg/pg_restore" -1 --no-owner --no-acl -d "$db" "$dir/$name.dump"
        "${restored[@]}" -f sql/diagnostics/verify_329_catalogue.sql
        "${restored[@]}" -f scripts/tests/327_dependency_cycles.sql | grep -Fx '80|6'
        "${restored[@]}" -f scripts/tests/329_sources.sql | python3 -B scripts/tests/329_sources.py
        "${restored[@]}" -f sql/10_validate_database.sql | cmp "$out/validation.txt" -
        "${restored[@]}" -f "$fingerprints" > "$out/$db.txt"
        cmp "$dir/$name.fingerprints.txt" "$out/$db.txt"
        # A fresh import has a new timestamp on the batch and four raw rows.
        grep -Ev '^(import_batch|import_row)\|' "$out/$db.txt" > "$out/$db.stable"
        grep -Ev '^(import_batch|import_row)\|' "$after" | cmp "$out/$db.stable" -
        "${restored[@]}" -f "$undo"
        "${restored[@]}" -f "$fingerprints" | cmp "$baseline" -
        echo "$db: validation, 23 fingerprints and undo OK"
    }
    verify_archive restored329 "$out"
    if [[ -e dump/$name.dump || -e dump/$name.dump.sha256 || -e dump/$name.fingerprints.txt ]]; then
        verify_archive published329 dump
    fi
fi

expect_refusal duplicate '329: batch already imported' "$after" -f "$apply"
for problem in notes source missing extra shared edge; do
    message='329: missing or edited batch data'
    if [[ $problem == extra || $problem == shared || $problem == edge ]]; then
        message='329: additional references to batch'
    fi
    expect_refusal "$problem" "$message" "$after" "${fixture[@]}" -v "$problem=on" -f "$reject"
done
sql -f "$undo"
sql -f "$fingerprints" | cmp "$baseline" -
sql -f scripts/tests/327_dependency_cycles.sql | grep -Fx '80|6'
echo 'Undo matched all 23 baseline fingerprints'
expect_refusal absent '329: missing or edited batch data' "$baseline" -f "$undo"
sql -f "$apply" | cmp "$out/applied.txt" -
sql -f scripts/tests/329_later.sql
echo 'Replay and undo with later allocations OK'
