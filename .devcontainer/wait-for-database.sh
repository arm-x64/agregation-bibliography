#!/usr/bin/env bash
set -euo pipefail

for ((attempt = 1; attempt <= 120; attempt++)); do
    if psql -X -qAt -v ON_ERROR_STOP=1 \
        -c "SELECT to_regclass('public.book_study_candidates') IS NOT NULL" 2>/dev/null \
        | grep -qx t; then
        echo "PostgreSQL and the bibliography schema are ready."
        exit 0
    fi
    sleep 1
done

echo "PostgreSQL or the bibliography schema was not ready after 120 seconds." >&2
exit 1
