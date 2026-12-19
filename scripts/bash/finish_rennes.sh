#!/usr/bin/env bash
# Run from repo root with PostgreSQL tools on PATH and a fresh output directory.
set -euo pipefail
input=$(realpath "$1")
mkdir -m 700 "$2"
export PGHOST=$(realpath "$2") PGUSER=postgres PGDATABASE=catalog
export PGDATA="$PGHOST/cluster"
unset PGSERVICE PGHOSTADDR
export PGPORT=5432
echo "7a9352f81f8e3940647f839f2f569ea4f3dc21a6eca706d6a5cefe4f6f0808c5  $input" | sha256sum -c -
initdb -U postgres -A trust --locale=C.UTF-8 > "$PGHOST/init.log"
pg_ctl -l "$PGHOST/server.log" -o "-k '$PGHOST' -h '' -c jit=off" -w start
trap 'pg_ctl -m fast -w stop' EXIT
createdb catalog
pg_restore --no-owner --no-acl -1 -d catalog "$input"
check() {
    psql -X -v ON_ERROR_STOP=1 -At -d "$1" -f sql/10_validate_database.sql > "$PGHOST/$1-$2.txt"
    cat "$PGHOST/$1-$2.txt"
    grep -Fxq "$2" "$PGHOST/$1-$2.txt"
}
check catalog '2509|0|0|2509|3082|2'
psql -X -x -v ON_ERROR_STOP=1 -f sql/diagnostics/formulaire_editions.sql
psql -X -f sql/data/06_resolve_missing_titles.sql
check catalog '2509|0|0|2509|3082|2'
psql -X -v apply=1 -f sql/data/06_resolve_missing_titles.sql
check catalog '2509|0|0|2509|3082|0'
output="$PGHOST/agregation-bibliography-2509-resolved.dump"
pg_dump -Fc -f "$output" catalog
createdb verified
pg_restore --no-owner --no-acl -1 -d verified "$output"
check verified '2509|0|0|2509|3082|0'
sha256sum "$output"
