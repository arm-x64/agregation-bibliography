#!/usr/bin/env bash
source "$(dirname "$0")/author_session.sh" || exit 1
start_author_cluster "$1" restored_links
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
