#!/usr/bin/env bash
set -euo pipefail
export PGHOST=$(realpath "$1")
export PGDATA="$PGHOST/cluster" PGPORT=5432 PGUSER=postgres PGDATABASE=inspected
unset PGHOSTADDR PGSERVICE
pg_ctl -l "$PGHOST/server.log" -o "-k '$PGHOST' -h '' -c jit=off" -w start
trap 'pg_ctl -m fast -w stop' EXIT
psql -X -At -v ON_ERROR_STOP=1 -f sql/diagnostics/audit_credits.sql
if [[ ${2:-} == migrate ]]; then
    createdb -T inspected linked
    psql -X -d linked -f sql/migrations/006_authors.sql
    pg_dump -Fc -f "$PGHOST/linked.dump" linked
    createdb restored_links
    pg_restore -1 -d restored_links "$PGHOST/linked.dump"
    for db in inspected restored_links; do
        psql -X -At -v ON_ERROR_STOP=1 -d "$db" -f sql/diagnostics/author_evidence.sql > "$PGHOST/$db.credits"
    done
    cmp "$PGHOST/inspected.credits" "$PGHOST/restored_links.credits"
    psql -X -At -v ON_ERROR_STOP=1 -d restored_links -f sql/10_validate_database.sql
fi
if [[ ${2:-} == test ]]; then
    psql -X -v ON_ERROR_STOP=1 -d restored_links -f sql/diagnostics/test_linked_books.sql
    python3 -m py_compile scripts/python/merge_duplicate_books.py
fi
