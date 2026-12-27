#!/usr/bin/env bash
# Sourced by the historical print review commands, run from the project root.
set -euo pipefail

start_review_cluster() {
    # These globals also serve the EXIT trap after this function returns.
    pg=$(realpath "$1")
    cluster=$(realpath "$2")
    export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGDATABASE=zuily_merge_test
    unset PGSERVICE PGHOSTADDR
    "$pg/pg_ctl" -D "$cluster" -l "$cluster/$3-server.log" \
        -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w -t 10 start
    trap '"$pg/pg_ctl" -D "$cluster" -m fast -w stop' EXIT
    PSQL=("$pg/psql" -X -v ON_ERROR_STOP=1)
}

review_merge() {
    local batch=$1 mode=$4 log=el_amrani
    local name=${batch#*_}
    case "$batch" in
        20_caldero_print|21_rouviere_print|22_objectif_print)
            log=${name%_print}
            [[ $mode != check ]] || return 2 ;;
    esac
    start_review_cluster "$2" "$3" "$log"
    case "$mode" in
        inspect) "${PSQL[@]}" -f "sql/diagnostics/inspect_${name}_merge.sql"; return ;;
        check) ;;
        verify)
            "${PSQL[@]}" -f "sql/data/${batch}_preview.sql"
            "${PSQL[@]}" -f "sql/data/${batch}_apply.sql" ;;
        *) return 2 ;;
    esac
    "${PSQL[@]}" -f "sql/diagnostics/verify_${name}_merge.sql"
    "${PSQL[@]}" -f sql/10_validate_database.sql
}
