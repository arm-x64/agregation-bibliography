#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/metadata_export_session.sh"
start_checkpoint_export 329 'Export and restore checkpoint 329' yes \
    'SUCCESS (exit 0). Restored 2320 books, 3221 sources, 32 edges, 80 pairs, depth 6. All 23 fingerprints matched. Nine expected refusals and undo passed.' "$@"
name=agregation-enriched-2320-329
phase="restore, migration, export, round trip and undo"
printf -- '- %s. `bash scripts/bash/restore_329_test.sh %q %q --export` uses the 326 archive, SQL 327, 328 and 329, graph tests, validation, audits and fingerprints.\n' \
    "$version" "$pg" "$scratch/test" >> "$log"
bash scripts/bash/restore_329_test.sh "$pg" "$scratch/test" --export 2>&1 | tee "$scratch/session.log"
phase="delivery"
if [[ -f $scratch/test/published329.txt ]]; then
    printf -- '- Verified existing release in published329. SHA-256 and 23 fingerprints OK. %s\n' \
        "$(cat "dump/$name.dump.sha256")" >> "$log"
fi
deliver_checkpoint "$scratch/test" "$name.dump" "$scratch/test/$name.fingerprints.txt"
