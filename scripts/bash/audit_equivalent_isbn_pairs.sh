#!/usr/bin/env bash
source "$(dirname "$0")/review_session.sh" || exit 1
start_review_cluster "$1" "$2" rouviere
case "$3" in
 inspect) "${PSQL[@]}" -f sql/diagnostics/find_equivalent_isbn_pairs.sql ;;
 metadata) "${PSQL[@]}" -f sql/diagnostics/find_missing_isbn_duplicates.sql ;;
 *) exit 2 ;;
esac
