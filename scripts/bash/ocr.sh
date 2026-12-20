#!/usr/bin/env bash
set -euo pipefail
export PGHOST=$(realpath "$1")
export PGDATA="$PGHOST/cluster" PGPORT=5432 PGUSER=postgres PGDATABASE=inspected
unset PGHOSTADDR PGSERVICE
pg_ctl -l "$PGHOST/server.log" -o "-k '$PGHOST' -h '' -c jit=off" -w start
trap 'pg_ctl -m fast -w stop' EXIT
export PGDATABASE=reviewed83_check
psql -X -At -v ON_ERROR_STOP=1 -f sql/diagnostics/ocr.sql > "$PGHOST/ocr2.txt"
wc -l "$PGHOST/ocr2.txt"
