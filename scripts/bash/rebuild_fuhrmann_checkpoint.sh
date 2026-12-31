#!/usr/bin/env bash
# Restore the validated 2496-title starting archive and replay published merges.
set -euo pipefail
pg=$(realpath "$1")
archive=$(realpath "$2")
cluster=$3
[[ ! -e "$cluster" ]]
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGDATABASE=zuily_merge_test
unset PGSERVICE PGHOSTADDR
"$pg/initdb" -D "$cluster" -U "$PGUSER" -A trust --locale=C.UTF-8 --encoding=UTF8
"$pg/pg_ctl" -D "$cluster" -l "$cluster/server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w -t 10 start
trap '"$pg/pg_ctl" -D "$cluster" -m fast -w stop' EXIT
"$pg/createdb" "$PGDATABASE"
"$pg/pg_restore" --exit-on-error --no-owner --no-acl -d "$PGDATABASE" "$archive"
for n in $(seq 19 172); do
  files=(sql/data/"${n}"_*_apply.sql)
  [[ ${#files[@]} == 1 && -f "${files[0]}" ]]
  printf 'Apply %s\n' "${files[0]}"
  "$pg/psql" -X -v ON_ERROR_STOP=1 -f "${files[0]}"
done
"$pg/psql" -X -v ON_ERROR_STOP=1 -f sql/diagnostics/verify_172_fresnel.sql
"$pg/psql" -X -v ON_ERROR_STOP=1 -f sql/10_validate_database.sql
"$pg/psql" -X -v ON_ERROR_STOP=1 -At -f sql/diagnostics/inspect_173_fuhrmann.sql
