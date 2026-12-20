#!/usr/bin/env bash
# Audit the isolated verified restore produced by finish_rennes.sh.
set -euo pipefail
export PGHOST=$(realpath "$1")
export PGDATA="$PGHOST/cluster" PGPORT=5432 PGUSER=postgres
unset PGHOSTADDR PGSERVICE
export DATABASE_URL='dbname=verified' PGOPTIONS='-c default_transaction_read_only=on'
pg_ctl -l "$PGHOST/server.log" -o "-k '$PGHOST' -h '' -c jit=off" -w start
trap 'pg_ctl -m fast -w stop' EXIT
python3 scripts/python/find_duplicate_books.py --output-dir "$2"
python3 scripts/python/review_remaining_duplicates.py --finder-dir "$2" --output-dir "$2"
