#!/usr/bin/env bash
# Run from the repository root with a PostgreSQL 17 bin directory and a new scratch path.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGTZ=UTC
(cd dump && sha256sum -c agregation-enriched-2310-320.dump.sha256)
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test321
"$pg/pg_restore" -1 --no-owner --no-acl -d test321 dump/agregation-enriched-2310-320.dump
sql() {
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test321 -f "$1"
}
reference=dump/agregation-enriched-2310-320.fingerprints.txt
fingerprints=sql/diagnostics/reviewed_catalogue_fingerprints.sql
sql sql/diagnostics/verify_320_catalogue.sql
sql "$fingerprints" | cmp "$reference" -
sql sql/diagnostics/review_321_editions.sql
