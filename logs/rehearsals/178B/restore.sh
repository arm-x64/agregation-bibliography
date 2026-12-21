#!/usr/bin/env bash
# Continue the isolated rehearsal on PostgreSQL 17.
set -euo pipefail
pg=$(realpath "$1"); cluster=$(realpath "$2"); mode="$3"
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGDATABASE=zuily_merge_test
unset PGSERVICE PGHOSTADDR
"$pg/pg_ctl" -D "$cluster" -l "$cluster/el_amrani-server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w -t 10 start
trap '"$pg/pg_ctl" -D "$cluster" -m fast -w stop' EXIT
PSQL=("$pg/psql" -X -v ON_ERROR_STOP=1)
[[ $(cat "$cluster/PG_VERSION") == 17 ]]
"${PSQL[@]}" -f logs/rehearsals/178B/restore.sql
