#!/usr/bin/env bash
set -euo pipefail
export PGHOST=$(realpath "$1")
export PGDATA="$PGHOST/cluster" PGPORT=5432 PGUSER=postgres PGDATABASE=inspected
unset PGHOSTADDR PGSERVICE
pg_ctl -l "$PGHOST/server.log" -o "-k '$PGHOST' -h '' -c jit=off" -w start
trap 'pg_ctl -m fast -w stop' EXIT
export PGDATABASE=restored_links
psql -X -At -v ON_ERROR_STOP=1 -f sql/diagnostics/people.sql
if [[ ${2:-} == apply ]]; then
    export PGDATABASE="$3"
    createdb -T restored_links "$PGDATABASE"
    psql -X -At -f sql/data/08_people.sql
    pg_dump -Fc -f "$PGHOST/$3.dump"
    createdb "${3}_verify"
    pg_restore -1 -d "${3}_verify" "$PGHOST/$3.dump"
    psql -X -At -v ON_ERROR_STOP=1 -d "${3}_verify" -f sql/diagnostics/people.sql -f sql/10_validate_database.sql
fi
