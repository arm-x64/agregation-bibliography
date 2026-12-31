#!/usr/bin/env bash
# Compare the production reports before and after the code-only refactor.
# Usage: bash scripts/review/compare_code_reduction.sh BASE PG_BIN PYTHON NEW_DIR
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
base=${1:?baseline commit}
pg=$(realpath "${2:?PostgreSQL 17 bin directory}")
python=$(realpath -s "${3:?Python executable}")
out=$(realpath -m "${4:?new report directory}")
mkdir "$out"
mkdir "$out/base"
git archive "$base" scripts/python scripts/review sql/misc/DuplicateDetectionOverview.sql \
    data/drawio/mathematics-roadmap.drawio | tar -x -C "$out/base"
root=$PWD
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55447 PGUSER=postgres PGTZ=UTC LC_ALL=C
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
unset password
export DATABASE_URL='dbname=report324'
"$pg/createdb" -T template0 report324
"$pg/pg_restore" -1 --no-owner --no-acl -d report324 dump/agregation-enriched-2310-324.dump
"$pg/createdb" -T template0 report_fixture
"$pg/psql" -X -v ON_ERROR_STOP=1 -d report_fixture -f scripts/review/code_reduction_overview_fixture.sql
for kind in before after; do
    code=$root
    if [[ $kind == before ]]; then code=$out/base; fi
    results=$out/$kind
    mkdir "$results"
    "$python" -m unittest discover -s "$code/scripts/python" -p 'test_*.py' -v > "$results/unittest.log" 2>&1
    "$python" "$code/scripts/python/find_duplicate_books.py" --output-dir "$results/finder" > "$results/finder.log"
    "$python" "$code/scripts/python/review_remaining_duplicates.py" --finder-dir "$results/finder" \
        --output-dir "$results/audit" > "$results/audit.log"
    for db in report324 report_fixture; do
        "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$db" \
            -f "$code/sql/misc/DuplicateDetectionOverview.sql" > "$results/$db.txt"
    done
    for topic in analysis_topology algebra probability numerical_optimization; do
        "$python" "$code/scripts/review/roadmap_$topic.py" > "$results/roadmap_$topic.txt"
    done
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d report324 \
        -f sql/diagnostics/reviewed_catalogue_fingerprints.sql > "$results/fingerprints.txt"
    cmp dump/agregation-enriched-2310-324.fingerprints.txt "$results/fingerprints.txt"
done
for dir in finder audit; do diff -ru "$out/before/$dir" "$out/after/$dir"; done
for report in report324 report_fixture roadmap_{analysis_topology,algebra,probability,numerical_optimization} fingerprints; do
    cmp "$out/before/$report.txt" "$out/after/$report.txt"
done
cat "$out/after/unittest.log" "$out/after/audit.log" "$out/after/report_fixture.txt"
echo "All report files match byte-for-byte; published fingerprints preserved."
