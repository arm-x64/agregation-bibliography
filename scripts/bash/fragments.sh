#!/usr/bin/env bash
set -euo pipefail
export PGHOST=$(realpath "$1")
export PGDATA="$PGHOST/cluster" PGPORT=5432 PGUSER=postgres PGDATABASE=inspected
unset PGHOSTADDR PGSERVICE
pg_ctl -l "$PGHOST/server.log" -o "-k '$PGHOST' -h '' -c jit=off" -w start
trap 'pg_ctl -m fast -w stop' EXIT
export PGDATABASE=fragments
if [[ $2 == 530 ]] && ! psql -X -d postgres -At -l | grep "^fragments|"; then
  createdb -T reviewed57_check fragments
fi
if [[ $2 != verify ]]; then
psql -X -q -At -v ON_ERROR_STOP=1 -f "sql/data/fragments/$2.sql"
fi
if [[ $2 == 948 ]]; then
  pg_dump -Fc -f "$PGHOST/repaired.dump" fragments
  createdb repaired_check
  pg_restore -1 -d repaired_check "$PGHOST/repaired.dump"
fi
if [[ $2 == 948 || $2 == verify ]]; then
  export PGDATABASE=repaired_check
  psql -X -q -At -v ON_ERROR_STOP=1 -f sql/diagnostics/archive_inventory.sql > "$PGHOST/repaired.hash"
  diff "$PGHOST/reviewed57-reviewed57_check.hash" "$PGHOST/repaired.hash"
  psql -X -At -v ON_ERROR_STOP=1 -f sql/10_validate_database.sql
  psql -X --csv -v ON_ERROR_STOP=1 -f sql/diagnostics/remaining.sql > "$PGHOST/repaired-open.csv"
  wc -l "$PGHOST/repaired-open.csv"
fi
