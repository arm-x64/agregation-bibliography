#!/usr/bin/env bash
source "$(dirname "$0")/review_session.sh" || exit 1
start_review_cluster "$1" "$2" el_amrani
[[ $(cat "$cluster/PG_VERSION") == 17 ]]
case "$3" in
 apply71-213)
   "${PSQL[@]}" -f sql/diagnostics/verify_dubuc_geometrie_plane_merge.sql
   apply_reviewed_merges 71 213 213_lelong ;;
 fingerprints) "${PSQL[@]}" -qAt -f sql/diagnostics/reviewed_catalogue_fingerprints.sql ;;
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
