#!/usr/bin/env bash
# Sourced by the historical print review commands, run from the project root.
set -euo pipefail

start_review_cluster() {
    # These globals also serve the EXIT trap after this function returns.
    pg=$(realpath "$1")
    cluster=$(realpath "$2")
    export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGDATABASE=zuily_merge_test
    unset PGSERVICE PGHOSTADDR
    "$pg/pg_ctl" -D "$cluster" -l "$cluster/${3:+$3-}server.log" \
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

apply_reviewed_merges() {
    local n files
    for ((n=$1; n<=$2; n++)); do
        files=(sql/data/"${n}"_*_apply.sql)
        [[ ${#files[@]} == 1 && -f "${files[0]}" ]]
        printf 'Apply %s\n' "${files[0]}"
        "${PSQL[@]}" -f "${files[0]}"
    done
    "${PSQL[@]}" -f "sql/diagnostics/verify_$3.sql" -f sql/10_validate_database.sql
}

# These two earlier rebuilds both require the 2,496-record archive.
rebuild_from_reviewed_archive() {
    local archive
    archive=$(realpath "$2")
    [[ ! -e $3 ]]
    "$1/initdb" -D "$3" -U postgres -A trust --locale=C.UTF-8 --encoding=UTF8
    start_review_cluster "$1" "$3" ""
    "$pg/createdb" "$PGDATABASE"
    "$pg/pg_restore" --exit-on-error --no-owner --no-acl -d "$PGDATABASE" "$archive"
    apply_reviewed_merges 19 "${4%%_*}" "$4"
}

# Earlier audit entry points expose progressively more read-only reports.
audit_duplicate_reports() {
    local limit=$1 level report
    shift
    start_review_cluster "$1" "$2" rouviere
    case "$3" in
        inspect)    level=1; report=find_equivalent_isbn_pairs ;;
        metadata)   level=2; report=find_missing_isbn_duplicates ;;
        broader)    level=3; report=find_metadata_duplicate_pairs ;;
        editions)   level=4; report=inspect_next_edition_candidates ;;
        inventory)  level=5; report=inventory_unresolved_duplicate_candidates ;;
        provenance) level=6; report=audit_candidate_source_provenance ;;
        *) return 2 ;;
    esac
    (( level <= limit )) || return 2
    "${PSQL[@]}" -f "sql/diagnostics/$report.sql"
}
