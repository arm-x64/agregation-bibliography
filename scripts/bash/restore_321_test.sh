#!/usr/bin/env bash
# Start a socket-only PostgreSQL 17 test cluster in a new private directory.
set -euo pipefail
export PATH="${1:?PostgreSQL 17 bin directory}:$PATH"
export PGHOST="${2:?new absolute test directory}"
[[ "$PGHOST" = /* ]]
mkdir -m 700 "$PGHOST"
(cd dump && sha256sum -c agregation-enriched-2310-320.dump.sha256)
initdb -D "$PGHOST/data" --locale=C.utf8 -E UTF8 -A trust > "$PGHOST/init.log"
pg_ctl -D "$PGHOST/data" -l "$PGHOST/server.log" -o "-k $PGHOST -h '' -c jit=off" -w start
createdb -T template0 test321
pg_restore --single-transaction --no-owner --no-acl -d test321 dump/agregation-enriched-2310-320.dump
psql -X -v ON_ERROR_STOP=1 -d test321 -f sql/diagnostics/verify_320_catalogue.sql
psql -XqAt -v ON_ERROR_STOP=1 -d test321 -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
    cmp dump/agregation-enriched-2310-320.fingerprints.txt -
psql -XqAt -v ON_ERROR_STOP=1 -d test321 -f sql/diagnostics/review_321_editions.sql
echo "Stop after testing with pg_ctl -D $PGHOST/data -m fast -w stop"
