#!/usr/bin/env bash
set -euo pipefail
export PGHOST=$(realpath "$1")
export PGDATA="$PGHOST/cluster" PGPORT=5432 PGUSER=postgres PGDATABASE=inspected
unset PGHOSTADDR PGSERVICE
pg_ctl -l "$PGHOST/server.log" -o "-k '$PGHOST' -h '' -c jit=off" -w start
trap 'pg_ctl -m fast -w stop' EXIT
export PGDATABASE=people_verify
if [[ ${2:-} != apply ]]; then
    psql -X -At -v ON_ERROR_STOP=1 -f sql/diagnostics/remaining.sql
    exit
fi
createdb -T people_verify "$3"
psql -X -d "$3" -f sql/data/09_remaining.sql
pg_dump -Fc -f "$PGHOST/$3.dump" "$3"
createdb "${3}_check"
pg_restore -1 -d "${3}_check" "$PGHOST/$3.dump"
for db in people_verify "${3}_check"; do
    psql -X -At -v ON_ERROR_STOP=1 -d "$db" -f sql/diagnostics/author_integrity.sql > "$PGHOST/$db.audit"
done
cmp "$PGHOST/people_verify.audit" "$PGHOST/${3}_check.audit"
export PGDATABASE="${3}_check"
psql -X -At -v ON_ERROR_STOP=1 -f sql/10_validate_database.sql -f sql/diagnostics/people.sql
psql -X --csv -v ON_ERROR_STOP=1 -f sql/diagnostics/remaining.sql > "$PGHOST/$3-open.csv"
wc -l "$PGHOST/$3-open.csv"
sha256sum "$PGHOST/$3.dump"
