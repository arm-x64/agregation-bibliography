#!/usr/bin/env bash
# Restore a new scratch database, or continue an existing isolated rehearsal.
set -euo pipefail
pg=$(realpath "$1"); cluster=$(realpath "$2"); archive=$(realpath "$3"); mode="$4"
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGDATABASE=zuily_merge_test
unset PGSERVICE PGHOSTADDR
"$pg/pg_ctl" -D "$cluster" -l "$cluster/zuily-server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w -t 10 start
trap '"$pg/pg_ctl" -D "$cluster" -m fast -w stop' EXIT
if [ "$mode" = inspect ]; then
 "$pg/createdb" -T template0 "$PGDATABASE"
 "$pg/pg_restore" -1 --exit-on-error --no-owner --no-acl -d "$PGDATABASE" "$archive"
 "$pg/psql" -X -v ON_ERROR_STOP=1 -f sql/diagnostics/inspect_zuily_print_merge.sql
elif [ "$mode" = verify ]; then
 "$pg/psql" -X -v ON_ERROR_STOP=1 -f sql/data/19_zuily_print_preview.sql
 "$pg/psql" -X -v ON_ERROR_STOP=1 -f sql/data/19_zuily_print_apply.sql
 "$pg/psql" -X -v ON_ERROR_STOP=1 -f sql/diagnostics/verify_zuily_print_merge.sql
 "$pg/psql" -X -v ON_ERROR_STOP=1 -f sql/10_validate_database.sql
else
 exit 2
fi
