#!/usr/bin/env bash
# Replay on a clean private copy. Refuse to overwrite any existing database.
set -euo pipefail
export PGHOST=$(realpath "$1")
export PGDATA="$PGHOST/cluster" PGPORT=5432 PGUSER=postgres PGDATABASE=normalized
unset PGHOSTADDR PGSERVICE
pg_ctl -l "$PGHOST/server.log" -o "-k '$PGHOST' -h '' -c jit=off" -w start
trap 'pg_ctl -m fast -w stop' EXIT
createdb -T verified normalized
review=sql/data/07_reviewed_authors.sql
cat data/review/authors/0[012].tsv > "$PGHOST/all.tsv"
psql -X -f "$review" < "$PGHOST/all.tsv"
psql -X -v apply=1 -f "$review" < "$PGHOST/all.tsv"
dump="$PGHOST/agregation-authors.dump"
test ! -e "$dump"
pg_dump -Fc -f "$dump"
createdb inspected
pg_restore --no-owner -1 -d inspected "$dump"
psql -X -d inspected -f "$review" < "$PGHOST/all.tsv"
for db in verified inspected; do
    psql -X -At -v ON_ERROR_STOP=1 -d "$db" -f sql/diagnostics/author_integrity.sql > "$PGHOST/$db.hash"
done
cmp "$PGHOST/verified.hash" "$PGHOST/inspected.hash"
psql -X -At -v ON_ERROR_STOP=1 -d inspected -f sql/10_validate_database.sql
sha256sum "$dump"
