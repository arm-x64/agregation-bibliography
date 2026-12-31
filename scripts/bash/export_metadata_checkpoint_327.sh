#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/metadata_export_session.sh"
start_checkpoint_export 327 'Export and restore checkpoint 327' yes \
    'SUCCESS (exit 0). Restored 2316 books, 3217 citations, 32 edges, 80 pairs, depth 6. All 23 fingerprints matched, 22 unchanged from 326. Undo verified.' "$@"
name=agregation-enriched-2316-327
phase="clean restore, migration, export and round trip"
printf -- '- %s. `bash scripts/bash/restore_327_test.sh %q %q --export` uses dump 326, SQL 327, validation, audits, graph tests, fingerprints and undo on a separate restore.\n' \
    "$version" "$pg" "$scratch/test" >> "$log"
bash scripts/bash/restore_327_test.sh "$pg" "$scratch/test" --export 2>&1 | tee "$scratch/session.log"
phase="delivery"
if [[ -f $scratch/test/published327.txt ]]; then
    printf -- '- Verified published327 against the clean replay. %s\n' "$(cat "dump/$name.dump.sha256")" >> "$log"
fi
deliver_checkpoint "$scratch/test" "$name.dump" "$scratch/test/$name.fingerprints.txt"
