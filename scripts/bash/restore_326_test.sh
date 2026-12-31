#!/usr/bin/env bash
# From the repository root. Retain reports and the stopped private PostgreSQL 17 cluster.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55446 PGUSER=postgres PGTZ=UTC LC_ALL=C
name=agregation-enriched-2310-325
(cd dump && sha256sum -c "$name.dump.sha256")
"$pg/postgres" --version
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test326
"$pg/pg_restore" -1 --no-owner --no-acl -d test326 "dump/$name.dump"
sql() {
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test326 "$@"
}
baseline="dump/$name.fingerprints.txt"
fingerprints=sql/diagnostics/reviewed_catalogue_fingerprints.sql
sql -f sql/diagnostics/verify_325_catalogue.sql
sql -f scripts/tests/325_dependency_cycles.sql | grep -Fx '68|6'
sql -f "$fingerprints" | cmp "$baseline" -
sql -f sql/diagnostics/review_325_editions.sql > "$out/editions.txt"
wc -l "$out/editions.txt"
sql -f sql/diagnostics/review_326.sql
if [[ ${3:-} == --review-only ]]; then exit 0; fi

apply=sql/data/326_candidates.sql
undo=sql/data/326_candidates_undo.sql
fixture=(-v apply=off -v source=off -v missing=off -v extra=off -v shared=off)
expect_refusal() {
    local label=$1 expected=$2 reference=$3 status=0
    shift 3
    sql "$@" 2> "$out/$label.txt" || status=$?
    [[ $status == 3 ]]
    grep -F "$expected" "$out/$label.txt"
    sql -f "$fingerprints" | cmp "$reference" -
}
reject=scripts/tests/326_reject.sql
expect_refusal isbn '326: ISBN already present' "$baseline" "${fixture[@]}" -v apply=on -f "$reject"
sql -f sql/data/326_candidates_preview.sql > "$out/preview.txt"
sql -f "$fingerprints" | cmp "$baseline" -
sql -f scripts/tests/326_apply.sql | tee "$out/applied.txt" | cmp "$out/preview.txt" -
cat "$out/applied.txt"
sql -f scripts/tests/326_sources.sql | python3 -B scripts/tests/326_sources.py
sql -f sql/10_validate_database.sql | tee "$out/validation.txt"
grep -Fx '2316|24|8|2294|3088|0' "$out/validation.txt"
[[ $(wc -l < "$out/validation.txt") == 4 ]]
sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql | tee "$out/audit.txt"
grep -Fx '2316|3088|3217|564|1236|1214|3876' "$out/audit.txt"
sql -f scripts/tests/325_dependency_cycles.sql | grep -Fx '68|6'
after="$out/after.txt"
sql -f "$fingerprints" > "$after"
changed='^(authors|authors_author_id_seq|book|book_author|book_book_id_seq|book_record|book_source|import_batch|import_row)\|'
grep -Ev "$changed" "$baseline" > "$out/protected.txt"
grep -Ev "$changed" "$after" | cmp "$out/protected.txt" -
[[ $(wc -l < "$out/protected.txt") == 14 ]]

# Export before destructive fixtures. Only the wrapper delivers a successful run.
if [[ ${3:-} == --export ]]; then
    name=agregation-enriched-2316-326
    sql -f sql/diagnostics/verify_326_catalogue.sql
    sql -f sql/diagnostics/audit_reviewed_metadata.sql > "$out/metadata.txt"
    sql -f scripts/tests/326_replay_imports.sql > "$out/imports.txt"
    "$pg/pg_dump" -Fc --no-owner --no-acl -d test326 -f "$out/$name.dump"
    (cd "$out" && sha256sum "$name.dump" > "$name.dump.sha256" && sha256sum -c "$name.dump.sha256")
    cp "$after" "$out/$name.fingerprints.txt"

    verify_archive() {
        local db=$1 dir=$2
        local -a restored=("$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$db")
        (cd "$dir" && sha256sum "$name.dump" | cmp "$name.dump.sha256" -)
        "$pg/createdb" -T template0 "$db"
        "$pg/pg_restore" -1 --no-owner --no-acl -d "$db" "$dir/$name.dump"
        "${restored[@]}" -f sql/diagnostics/verify_326_catalogue.sql
        "${restored[@]}" -f scripts/tests/325_dependency_cycles.sql | grep -Fx '68|6'
        "${restored[@]}" -f scripts/tests/326_sources.sql | python3 -B scripts/tests/326_sources.py
        "${restored[@]}" -f sql/10_validate_database.sql | cmp "$out/validation.txt" -
        "${restored[@]}" -f sql/diagnostics/audit_metadata_final_checkpoint.sql > "$out/$db.audit"
        # Compare the import digest against this archive, then compare actual rows across runs.
        grep -Fx "imports|$(grep '^import_row|' "$dir/$name.fingerprints.txt" | cut -d'|' -f3)" "$out/$db.audit"
        diff -I '^imports|' "$out/audit.txt" "$out/$db.audit"
        "${restored[@]}" -f scripts/tests/326_replay_imports.sql | cmp "$out/imports.txt" -
        "${restored[@]}" -f sql/diagnostics/audit_reviewed_metadata.sql | cmp "$out/metadata.txt" -
        "${restored[@]}" -f "$fingerprints" > "$out/$db.txt"
        cmp "$dir/$name.fingerprints.txt" "$out/$db.txt"
        # Each independent replay timestamps the new batch and its six rows.
        grep -Ev '^(import_batch|import_row)\|' "$out/$db.txt" > "$out/$db.stable"
        grep -Ev '^(import_batch|import_row)\|' "$after" | cmp "$out/$db.stable" -
        echo "$db: validation, audits and 23 published fingerprints OK"
    }
    verify_archive restored326 "$out"
    if [[ -e dump/$name.dump || -e dump/$name.dump.sha256 || -e dump/$name.fingerprints.txt ]]; then
        verify_archive published326 dump
    fi
fi

expect_refusal duplicate '326: batch already imported' "$after" -f "$apply"
for problem in notes source missing extra shared; do
    message='326: missing or edited batch data'
    if [[ $problem == extra || $problem == shared ]]; then
        message='326: additional references to batch'
    fi
    expect_refusal "$problem" "$message" "$after" "${fixture[@]}" -v "$problem=on" -f "$reject"
done
sql -f "$undo"
sql -f "$fingerprints" | cmp "$baseline" -
sql -f sql/diagnostics/verify_325_catalogue.sql
echo 'Undo matched all 23 published fingerprints'
expect_refusal absent '326: missing or edited batch data' "$baseline" -f "$undo"
sql -f "$apply" | cmp "$out/applied.txt" -
sql -f scripts/tests/326_later.sql
echo 'Replay and undo with later allocations OK'
