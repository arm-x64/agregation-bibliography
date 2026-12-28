#!/usr/bin/env bash
# Run from the project root with an isolated author review cluster.
set -euo pipefail

start_author_cluster() {
    PGHOST=$(realpath "$1")
    export PGHOST PGDATA="$PGHOST/cluster" PGPORT=5432 PGUSER=postgres PGDATABASE="$2"
    unset PGHOSTADDR PGSERVICE
    local listen="-k '$PGHOST' -h ''"
    # Some test containers disallow Unix sockets. PGHOST remains the artefact path.
    if [[ ${AUTHOR_REVIEW_TCP:-} == 1 ]]; then
        export PGHOSTADDR=127.0.0.1 PGPORT=55439
        listen="-h $PGHOSTADDR -k '' -p $PGPORT"
    fi
    pg_ctl -l "$PGHOST/server.log" -o "$listen -c jit=off" -w start || return 1
    trap 'pg_ctl -m fast -w stop' EXIT
}

apply_credit_batch() {
    local base=$1 migration=$2 report=$3 target=$4 db
    createdb -T "$base" "$target"
    psql -X -v ON_ERROR_STOP=1 -d "$target" -f "sql/data/$migration.sql"
    pg_dump -Fc -f "$PGHOST/$target.dump" "$target"
    createdb "${target}_check"
    pg_restore -1 -d "${target}_check" "$PGHOST/$target.dump"
    for db in "$base" "${target}_check"; do
        psql -X -At -v ON_ERROR_STOP=1 -d "$db" -f sql/diagnostics/compare_rennes_sources.sql > "$PGHOST/$target-$db.hash"
    done
    diff "$PGHOST/$target-$base.hash" "$PGHOST/$target-${target}_check.hash"
    export PGDATABASE="${target}_check"
    psql -X -At -v ON_ERROR_STOP=1 -f sql/10_validate_database.sql -f sql/diagnostics/people.sql
    psql -X --csv -v ON_ERROR_STOP=1 -f "sql/diagnostics/$report.sql" > "$PGHOST/$target-open.csv"
    wc -l "$PGHOST/$target-open.csv"
}
