#!/usr/bin/env bash
# From the repository root. Retain reports and the stopped private PostgreSQL 17 cluster.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST="$out" PGPORT=55445 PGUSER=postgres PGTZ=UTC LC_ALL=C
python3 -B scripts/review/roadmap_differential_equations.py | tee "$out/topics.txt"
name=agregation-enriched-2310-324
(cd dump && sha256sum -c "$name.dump.sha256")
"$pg/postgres" --version
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth-local=trust --auth-host=reject > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h '' -k '$out' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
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
