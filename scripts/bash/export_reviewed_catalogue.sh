#!/usr/bin/env bash
# Run from the repository root against the stopped step-213 test cluster.
set -euo pipefail
umask 077
pg=$(realpath "$1")
cluster=$(realpath "$2")
out=$(realpath -m "$3")
[[ $(cat "$cluster/PG_VERSION") == 17 && ! -e "$out" && ! -e "$out.sha256" ]]
[[ $("$pg/pg_dump" --version) == *" 17."* ]]
scratch=$(mktemp -d /tmp/catalogue.XXXXXXXX)
echo "Verification logs: $scratch"
export PGHOST="$scratch" PGPORT=55439 PGUSER=postgres
unset PGHOSTADDR PGDATABASE PGSERVICE
source_db=zuily_merge_test
verify=reviewed_restore_${scratch##*.}
verify=${verify,,}
"$pg/pg_ctl" -D "$cluster" -l "$scratch/server.log" -o "-h '' -k $scratch -p $PGPORT -c jit=off" -w start
trap '"$pg/pg_ctl" -D "$cluster" -m fast -w stop' EXIT
check_db() {
  "$pg/psql" -X -v ON_ERROR_STOP=1 -d "$1" -f sql/diagnostics/verify_213_lelong.sql -f sql/10_validate_database.sql
  "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$1" -f sql/diagnostics/reviewed_catalogue_fingerprints.sql > "$scratch/$1.txt"
}
check_db "$source_db"
"$pg/pg_dump" -Fc --no-owner --no-acl -d "$source_db" -f "$scratch/reviewed.dump"
"$pg/createdb" -T template0 "$verify"
"$pg/pg_restore" -1 --no-owner --no-acl -d "$verify" "$scratch/reviewed.dump"
check_db "$verify"
cmp "$scratch/$source_db.txt" "$scratch/$verify.txt"
cat "$scratch/$verify.txt"
cp "$scratch/reviewed.dump" "$out"
cd "$(dirname "$out")"
sha256sum "$(basename "$out")" > "$out.sha256"
sha256sum -c "$out.sha256"
