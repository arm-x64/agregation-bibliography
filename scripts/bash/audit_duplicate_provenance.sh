#!/usr/bin/env bash
source "$(dirname "$0")/review_session.sh" || exit 1
start_review_cluster "$1" "$2" rouviere
case "$3" in
 inspect) "${PSQL[@]}" -f sql/diagnostics/find_equivalent_isbn_pairs.sql ;;
 metadata) "${PSQL[@]}" -f sql/diagnostics/find_missing_isbn_duplicates.sql ;;
 broader) "${PSQL[@]}" -f sql/diagnostics/find_metadata_duplicate_pairs.sql ;;
 editions) "${PSQL[@]}" -f sql/diagnostics/inspect_next_edition_candidates.sql ;;
 inventory) "${PSQL[@]}" -f sql/diagnostics/inventory_unresolved_duplicate_candidates.sql ;;
 provenance) "${PSQL[@]}" -f sql/diagnostics/audit_candidate_source_provenance.sql ;;
 *) exit 2 ;;
esac
