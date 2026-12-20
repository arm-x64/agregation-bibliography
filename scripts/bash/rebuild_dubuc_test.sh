#!/usr/bin/env bash
# From repository root, PostgreSQL 17 only. New test directory required.
set -euo pipefail
export PATH="$(realpath "$1"):$PATH" PGUSER=postgres PGHOST=127.0.0.1 PGPORT=55439 PGDATABASE=zuily_merge_test
unset PGSERVICE PGHOSTADDR
pg_ctl --version | grep ' 17\.'
dir=$(realpath -m "$2")
mkdir "$dir"
initdb -D "$dir" -U postgres -A trust --encoding=UTF8 --locale=C.utf8
pg_ctl -D "$dir" -l "$dir/rebuild.log" -o "-h 127.0.0.1 -k '' -p 55439 -c jit=off" -w start
trap 'pg_ctl -D "$dir" -m fast -w stop' EXIT
createdb zuily_merge_test
pg_restore --no-owner --no-acl -1 -d zuily_merge_test dump/agregation-authors-1797767456.dump
for file in sql/migrations/006_authors.sql sql/data/{08_people,09_remaining,10_ocr}.sql sql/data/fragments/[0-9]*.sql sql/data/{11_credits35,12_credits17,13_credits11,14_credits08,15_authority_checks}.sql sql/data/{16..70}_*_apply.sql sql/diagnostics/verify_dubuc_geometrie_plane_merge.sql sql/10_validate_database.sql; do
  echo "$file"
  psql -X -q -v ON_ERROR_STOP=1 -f "$file"
done
