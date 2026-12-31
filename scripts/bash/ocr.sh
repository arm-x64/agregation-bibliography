#!/usr/bin/env bash
source "$(dirname "$0")/author_session.sh" || exit 1
start_author_cluster "$1" reviewed83_check
psql -X -At -v ON_ERROR_STOP=1 -f sql/diagnostics/ocr.sql > "$PGHOST/ocr2.txt"
wc -l "$PGHOST/ocr2.txt"
if [[ ${2:-} == apply ]]; then
    apply_credit_batch reviewed83_check 10_ocr remaining "$3"
fi
