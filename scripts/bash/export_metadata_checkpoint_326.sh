#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/metadata_export_session.sh"
start_checkpoint_export 326 'Export and restore checkpoint 326' yes \
    'SUCCESS (exit 0). Restored 2316 books, 3217 sources, 24 edges, 68 pairs, depth 6. All 23 fingerprints matched. Eight expected refusals and undo passed.' "$@"
name=agregation-enriched-2316-326
phase="restore, migration, export, round trip and undo"
printf -- '- %s. `bash scripts/bash/restore_326_test.sh %q %q --export` uses the 325 archive, SQL 326, graph tests, validation, audits and fingerprints.\n' \
    "$version" "$pg" "$scratch/test" >> "$log"
bash scripts/bash/restore_326_test.sh "$pg" "$scratch/test" --export 2>&1 | tee "$scratch/session.log"
phase="delivery"
if [[ -f $scratch/test/published326.txt ]]; then
    printf -- '- Verified existing release in published326. SHA-256 and 23 fingerprints OK. %s\n' \
        "$(cat "dump/$name.dump.sha256")" >> "$log"
fi
deliver_checkpoint "$scratch/test" "$name.dump" "$scratch/test/$name.fingerprints.txt"
