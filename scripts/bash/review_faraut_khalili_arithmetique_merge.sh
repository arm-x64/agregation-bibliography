#!/usr/bin/env bash
# Continue the isolated rehearsal after the Zuily merge.
set -euo pipefail
pg=$(realpath "$1"); cluster=$(realpath "$2"); mode="$3"
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGDATABASE=zuily_merge_test
unset PGSERVICE PGHOSTADDR
"$pg/pg_ctl" -D "$cluster" -l "$cluster/el_amrani-server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w -t 10 start
trap '"$pg/pg_ctl" -D "$cluster" -m fast -w stop' EXIT
PSQL=("$pg/psql" -X -v ON_ERROR_STOP=1)
case "$mode" in
 inspect) "${PSQL[@]}" -f sql/diagnostics/inspect_faraut_khalili_arithmetique_merge.sql ;;
 check) "${PSQL[@]}" -f sql/diagnostics/verify_faraut_khalili_arithmetique_merge.sql; "${PSQL[@]}" -f sql/10_validate_database.sql ;;
 verify)
   "${PSQL[@]}" -f sql/data/65_faraut_khalili_arithmetique_preview.sql
   "${PSQL[@]}" -f sql/data/65_faraut_khalili_arithmetique_apply.sql
   "${PSQL[@]}" -f sql/diagnostics/verify_faraut_khalili_arithmetique_merge.sql
   "${PSQL[@]}" -f sql/10_validate_database.sql ;;
 *) exit 2 ;;
esac
