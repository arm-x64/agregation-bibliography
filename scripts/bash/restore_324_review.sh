#!/usr/bin/env bash
# PostgreSQL 17, private cluster. Keep reports and the stopped data directory.
set -euo pipefail
umask 077
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new test directory}")
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55443 PGUSER=postgres PGTZ=UTC LC_ALL=C
(cd dump && sha256sum -c agregation-enriched-2310-320.dump.sha256)
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$out/data" -m fast -w stop' EXIT
export PGPASSWORD="$password"
"$pg/createdb" -T template0 test324
"$pg/pg_restore" -1 --no-owner --no-acl -d test324 dump/agregation-enriched-2310-320.dump
sql() {
    "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d test324 "$@"
}
reference=dump/agregation-enriched-2310-320.fingerprints.txt
fingerprints=sql/diagnostics/reviewed_catalogue_fingerprints.sql
sql -f sql/diagnostics/verify_320_catalogue.sql
sql -f "$fingerprints" | cmp "$reference" -
sql -f sql/diagnostics/review_324_editions.sql > "$out/editions.txt"
wc -l "$out/editions.txt"
exit 0
