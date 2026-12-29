#!/usr/bin/env bash
# Independently compare exact generated metadata SQL and psql inspection reports.
# Usage: bash scripts/review/compare_inspection_metadata.sh BASE PG_BIN PYTHON NEW_DIR
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
root=$PWD
base=${1:?baseline commit}
pg=$(realpath "${2:?PostgreSQL 17 bin directory}")
python=$(realpath -s "${3:?Python executable}")
out=$(realpath -m "${4:?new report directory}")
mkdir "$out" "$out/base"
git archive "$base" scripts/review sql/data sql/diagnostics | tar -x -C "$out/base"
cp -a "$out/base" "$out/candidate"
cp scripts/review/{metadata_sql,build_metadata_011,build_metadata_012,build_metadata_013,build_metadata_014,build_metadata_015,build_metadata_016,build_metadata_018,build_metadata_019,build_metadata_batch002}.py "$out/candidate/scripts/review/"
for n in batch002 011 012 013 014 015 016 018 019; do
    script=scripts/review/build_metadata_$n.py
    (cd "$out/base" && "$python" "$script")
    (cd "$out/candidate" && "$python" "$script")
    diff -ru "$out/base/sql/data" "$out/candidate/sql/data"
    echo "$script: generated SQL identical"
done
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55448 PGUSER=postgres PGTZ=UTC LC_ALL=C
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
unset password
"$pg/createdb" -T template0 inspect324
"$pg/pg_restore" -1 --no-owner --no-acl -d inspect324 dump/agregation-enriched-2310-324.dump
psql=("$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d inspect324)
mkdir "$out/before" "$out/after" "$out/other_cwd"
# -e includes every executed SQL query, allowing exact expanded text AND result comparison.
for report in sql/diagnostics/inspect_*_merge.sql; do
    name=${report##*/}
    "${psql[@]}" -e -f "$out/base/$report" > "$out/before/$name"
    "${psql[@]}" -e -f "$report" > "$out/after/$name"
    (cd "$out" && "${psql[@]}" -e -f "$root/$report") > "$out/other_cwd/$name"
    cmp "$out/before/$name" "$out/after/$name"
    cmp "$out/after/$name" "$out/other_cwd/$name"
    echo "$name: exact expanded SQL and results identical from both working directories"
done
"${psql[@]}" -f sql/diagnostics/reviewed_catalogue_fingerprints.sql > "$out/fingerprints.txt"
cmp dump/agregation-enriched-2310-324.fingerprints.txt "$out/fingerprints.txt"
echo "Published catalogue fingerprints preserved."
