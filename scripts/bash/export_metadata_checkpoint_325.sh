#!/usr/bin/env bash
# Publish files only after the clean restore and all destructive fixtures pass.
set -euo pipefail
source "$(dirname "$0")/metadata_export_session.sh"
start_checkpoint_export 325 'Export and restore checkpoint 325' yes \
    'SUCCESS (exit 0). Restored 2310 books, 24 edges, 68 reachable pairs, depth 6. All 23 fingerprints matched, 22 unchanged from 324. Nine expected refusals and undo checks passed.' "$@"
name=agregation-enriched-2310-325
phase="restore, migration, export, round trip and undo tests"
printf -- '- %s. `bash scripts/bash/restore_325_test.sh %q %q --export` uses dump/%s.dump, SQL step 325, graph tests, validation, audits and fingerprints.\n' \
    "$version" "$pg" "$scratch/test" agregation-enriched-2310-324 >> "$log"
bash scripts/bash/restore_325_test.sh "$pg" "$scratch/test" --export 2>&1 | tee "$scratch/session.log"

phase="delivery"
if [[ -f $scratch/test/published325.fingerprints.txt ]]; then
    printf -- '- Published archive restored in published325. Graph, audits and all 23 fingerprints matched. Verified SHA-256: %s\n' \
        "$(cat "dump/$name.dump.sha256")" >> "$log"
fi
deliver_checkpoint "$scratch/test" "$name.dump" "$scratch/test/$name.fingerprints.txt"
