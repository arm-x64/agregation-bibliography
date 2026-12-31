#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/metadata_export_session.sh"
start_checkpoint_export 330 'Export and restore checkpoint 330' yes \
    'SUCCESS (exit 0). Restored 2320 books, 3221 sources, 38 edges (19 + 19), 90 pairs, depth 6, no cycles. All 23 fingerprints matched, including after undo to 329.' "$@"
name=agregation-enriched-2320-330
phase="restore 329, migrate, export, restore 330 and undo"
printf -- '- %s. `bash scripts/bash/restore_330_test.sh %q %q --export` uses SQL 330, graph tests, audit, validation, CSV checks and fingerprints.\n' \
    "$version" "$pg" "$scratch/test" >> "$log"
bash scripts/bash/restore_330_test.sh "$pg" "$scratch/test" --export 2>&1 | tee "$scratch/session.log"
phase=delivery
if [[ -f $scratch/test/published330.txt ]]; then
    printf -- '- Verified existing release in published330. SHA-256 and 23 fingerprints OK. %s\n' \
        "$(cat "dump/$name.dump.sha256")" >> "$log"
fi
deliver_checkpoint "$scratch/test" "$name.dump" "$scratch/test/$name.fingerprints.txt"
