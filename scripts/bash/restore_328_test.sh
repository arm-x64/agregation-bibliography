#!/usr/bin/env bash
# From the repository root, with a new output directory. Reports and cluster are retained.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55448 PGUSER=postgres PGTZ=UTC LC_ALL=C
name=agregation-enriched-2316-326
(cd dump && sha256sum -c "$name.dump.sha256")
"$pg/postgres" --version | grep ' 17\.'
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test328
"$pg/pg_restore" -1 --no-owner --no-acl -d test328 "dump/$name.dump"
sql() {
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test328 "$@"
}
fp=sql/diagnostics/reviewed_catalogue_fingerprints.sql
audit=sql/diagnostics/audit_metadata_final_checkpoint.sql
apply=sql/data/328_subjects.sql
undo=sql/data/328_subjects_undo.sql
before="$out/327.txt"
after="$out/328.txt"
reject() {
    local label=$1 expected=$2 reference=$3 status=0
    shift 3
    sql "$@" 2> "$out/$label.txt" || status=$?
    [[ $status == 3 ]]
    grep -F "$expected" "$out/$label.txt"
    sql -f "$fp" | cmp "$reference" -
}
sql -f sql/diagnostics/verify_326_catalogue.sql
sql -f "$fp" | cmp "dump/$name.fingerprints.txt" -
reject premature '328: missing or edited step 327' "dump/$name.fingerprints.txt" -f "$apply"
sql -f sql/data/327_study_paths.sql > "$out/edges.txt"
sql -f scripts/tests/327_dependency_cycles.sql | grep -Fx '80|6'
sql -f "$fp" > "$before"
grep -Fx 'dependency|32|10ce3d2171857c37d9af3f6af188c7e8' "$before"
sql -f "$audit" > "$out/audit.txt"
grep -Fx '2316|3088|3217|564|1236|1214|3876' "$out/audit.txt"
identity='328: edition or source mismatch'
conflict='328: unexpected subject, entire batch cancelled'
fixtures=(-v edition=off -v isbn=off -v source=off)
for fixture in edition isbn source; do
    reject "$fixture" "$identity" "$before" "${fixtures[@]}" -v "$fixture=on" \
        -v undo328=off -f scripts/tests/328_reject.sql
done
reject occupied "$conflict" "$before" "${fixtures[@]}" -v undo328=off -f scripts/tests/328_reject.sql
sql -f sql/data/328_subjects_preview.sql > "$out/preview.txt"
sql -f "$fp" | cmp "$before" -
sql -f scripts/tests/328_subjects.sql | tee "$out/applied.txt" | cmp "$out/preview.txt" -
[[ $(wc -l < "$out/applied.txt") == 13 ]]
sql -f scripts/tests/327_dependency_cycles.sql | grep -Fx '80|6'
sql -f sql/10_validate_database.sql | tee "$out/validation.txt"
grep -Fx '2316|32|14|2288|3088|0' "$out/validation.txt"
[[ $(wc -l < "$out/validation.txt") == 4 ]]
sql -f "$audit" | cmp "$out/audit.txt" -
sql -f "$fp" > "$after"
grep -Ev '^(book|book_record)\|' "$before" > "$out/protected.txt"
[[ $(wc -l < "$out/protected.txt") == 21 ]]
grep -Ev '^(book|book_record)\|' "$after" | cmp "$out/protected.txt" -
sql -f scripts/tests/328_explorer.sql > "$out/catalogue.json"
reject repeat "$conflict" "$after" -f "$apply"
reject edited "$conflict" "$after" "${fixtures[@]}" -v undo328=on -f scripts/tests/328_reject.sql
sql -f "$undo" > "$out/undo.txt"
sql -f "$fp" | cmp "$before" -
reject absent "$conflict" "$before" -f "$undo"
sql -f "$apply" | cmp "$out/applied.txt" -
sql -f "$fp" | cmp "$after" -
echo '328: preview, 13 changes, 21 protected fingerprints, undo, replay and 8 refusals OK'
