#!/usr/bin/env bash
# Continue the isolated rehearsal on PostgreSQL 17.
set -euo pipefail
pg=$(realpath "$1"); cluster=$(realpath "$2"); mode="$3"
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGDATABASE=zuily_merge_test
unset PGSERVICE PGHOSTADDR
"$pg/pg_ctl" -D "$cluster" -l "$cluster/el_amrani-server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w -t 10 start
trap '"$pg/pg_ctl" -D "$cluster" -m fast -w stop' EXIT
PSQL=("$pg/psql" -X -v ON_ERROR_STOP=1)
[[ $(cat "$cluster/PG_VERSION") == 17 ]]
case "$mode" in
 files) "${PSQL[@]}" -At -f sql/diagnostics/citation_files.sql ;;
 caldero129) "${PSQL[@]}" -At -f sql/diagnostics/inspect_129_caldero_series.sql ;;
 inspect) "${PSQL[@]}" -At -f sql/diagnostics/inspect_print_cases.sql ;;
 final134) "${PSQL[@]}" -f sql/diagnostics/check_after_dantzer.sql -f sql/10_validate_database.sql ;;
 final111) "${PSQL[@]}" -f sql/diagnostics/check_after_reinhardt.sql -f sql/10_validate_database.sql ;;
 final108) "${PSQL[@]}" -f sql/diagnostics/check_after_demazure.sql -f sql/10_validate_database.sql ;;
 final107) "${PSQL[@]}" -f sql/diagnostics/check_after_gourdon.sql -f sql/10_validate_database.sql ;;
 final100) "${PSQL[@]}" -f sql/diagnostics/check_after_perrin_isbn.sql -f sql/10_validate_database.sql ;;
 final99) "${PSQL[@]}" -f sql/diagnostics/check_after_perrin.sql -f sql/10_validate_database.sql ;;
 final98) "${PSQL[@]}" -f sql/diagnostics/check_after_samuel.sql -f sql/10_validate_database.sql ;;
 check96) "${PSQL[@]}" -f sql/diagnostics/verify_96_barbe.sql -f sql/10_validate_database.sql ;;
 verify)
   [[ $4 =~ ^[0-9]+_[a-z0-9_]+$ ]]
   "${PSQL[@]}" -f "sql/data/${4}_preview.sql" -f "sql/data/${4}_apply.sql" -f "sql/diagnostics/verify_${4}.sql" -f sql/10_validate_database.sql ;;
 *) exit 2 ;;
esac
