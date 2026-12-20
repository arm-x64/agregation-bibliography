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
if [[ ${2:-} == apply ]]; then
  createdb -T reviewed83_check "$3"
  psql -X -v ON_ERROR_STOP=1 -d "$3" -f sql/data/10_ocr.sql
  pg_dump -Fc -f "$PGHOST/$3.dump" "$3"
  createdb "${3}_check"
  pg_restore -1 -d "${3}_check" "$PGHOST/$3.dump"
  for db in reviewed83_check "${3}_check"; do
    psql -X -At -v ON_ERROR_STOP=1 -d "$db" -f sql/diagnostics/compare_rennes_sources.sql > "$PGHOST/$3-$db.hash"
  done
  diff "$PGHOST/$3-reviewed83_check.hash" "$PGHOST/$3-${3}_check.hash"
  export PGDATABASE="${3}_check"
  psql -X -At -v ON_ERROR_STOP=1 -f sql/10_validate_database.sql -f sql/diagnostics/people.sql
  psql -X --csv -v ON_ERROR_STOP=1 -f sql/diagnostics/remaining.sql > "$PGHOST/$3-open.csv"
  wc -l "$PGHOST/$3-open.csv"
fi
