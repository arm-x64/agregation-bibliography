#!/usr/bin/env bash
set -euo pipefail
pg=$(realpath "$1")
archive=$(realpath "$2")
root=$(realpath "$3")
restore_user=$("$pg/pg_restore" --list "$archive" | grep -m1 -E 'TABLE (public )?book ' | awk '{print $NF}')
[[ "$restore_user" =~ ^[a-zA-Z_][a-zA-Z_0-9]*$ ]]
export PGHOST="$root/socket" PGPORT=55432 PGUSER="$restore_user" PGDATABASE=reviewed
unset PGHOSTADDR PGSERVICE
mkdir -p "$PGHOST"
test ! -e "$root/cluster"
"$pg/initdb" -D "$root/cluster" -U "$PGUSER" -A trust --encoding=UTF8 --locale=C.utf8 >/dev/null
"$pg/pg_ctl" -D "$root/cluster" -l "$root/server.log" -o "-k '$PGHOST' -h '' -p $PGPORT -c jit=off" -w start
"$pg/createdb" "$PGDATABASE"
"$pg/pg_restore" -1 --exit-on-error --no-owner --no-acl -d "$PGDATABASE" "$archive"
"$pg/psql" -X -v ON_ERROR_STOP=1 -f sql/migrations/006_authors.sql
for f in sql/data/{08_people,09_remaining,10_ocr}.sql; do "$pg/psql" -X -v ON_ERROR_STOP=1 -f "$f"; done
for f in sql/data/fragments/[0-9]*.sql; do "$pg/psql" -X -v ON_ERROR_STOP=1 -f "$f"; done
for f in sql/data/{11_credits35,12_credits17,13_credits11,14_credits08,15_authority_checks}.sql; do "$pg/psql" -X -v ON_ERROR_STOP=1 -f "$f"; done
"$pg/psql" -X -v ON_ERROR_STOP=1 -f sql/10_validate_database.sql
