#!/usr/bin/env bash
# Rebuild the protected 2310-record baseline and its reviewed metadata in a fresh offline PostgreSQL 17 cluster.
set -euo pipefail
repo=$(cd "$(dirname "$0")/../.." && pwd)
cd "$repo"
source "$repo/scripts/bash/metadata_review_pg17.sh"
prepare_metadata_pg17 "${1:?Provide a new scratch directory}"
inputs=(dump/agregation-reviewed-2310.dump)
for i in $(seq 214 262); do
    mapfile -t matched < <(find sql/data -maxdepth 1 -name "${i}_*.sql" ! -name '*preview.sql' | sort)
    test "${#matched[@]}" = 1
    inputs+=("${matched[0]}")
done
python3 scripts/review/run_standalone_author_review.py "$bin" "$scratch/cluster" "$scratch/replay" "${inputs[@]}" sql/10_validate_database.sql sql/diagnostics/audit_metadata_final_checkpoint.sql sql/diagnostics/audit_reviewed_metadata.sql
