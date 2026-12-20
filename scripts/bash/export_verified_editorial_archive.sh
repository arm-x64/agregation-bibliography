#!/usr/bin/env bash
# Export the corrected PostgreSQL 17 replay and validate a separate restore.
set -euo pipefail
pg=$(realpath "$1")
cluster=$(realpath "$2")
archive=$(realpath -m "$3")
port=55439
verify="editorial_archive_verify_$(date -u +%s)"
test ! -e "$archive"
mkdir -p "$(dirname "$archive")"
"$pg/pg_ctl" -D "$cluster" -l "$archive.server.log" -o "-h 127.0.0.1 -k '' -p $port -c jit=off" -w -t 10 start
trap '"$pg/pg_ctl" -D "$cluster" -m fast -w stop' EXIT
export PGHOST=127.0.0.1 PGPORT="$port" PGUSER=postgres
unset PGHOSTADDR PGDATABASE PGSERVICE
"$pg/pg_dump" -Fc --no-owner --no-acl -d postgres -f "$archive"
"$pg/createdb" -T template0 "$verify"
"$pg/pg_restore" -1 --exit-on-error --no-owner --no-acl -d "$verify" "$archive"
for sql in sql/diagnostics/verify_credit_599.sql sql/diagnostics/verify_delcourt_jury_provenance.sql \
 sql/diagnostics/verify_arnaudies_fraysse_after_editorial.sql sql/diagnostics/verify_ramis_editorial_links.sql \
 sql/10_validate_database.sql; do
 "$pg/psql" -X -v ON_ERROR_STOP=1 -d "$verify" -f "$sql"
done
for db in postgres "$verify"; do
 "$pg/psql" -X -A -t -v ON_ERROR_STOP=1 -d "$db" -f sql/diagnostics/editorial_archive_fingerprints.sql >"$archive.$db.fingerprints"
done
cmp "$archive.postgres.fingerprints" "$archive.$verify.fingerprints"
echo 'Verified all eight table fingerprints after restore.'
sha256sum "$archive"
