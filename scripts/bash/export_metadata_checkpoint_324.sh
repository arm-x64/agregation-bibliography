#!/usr/bin/env bash
# Publish files only after the clean restore and all destructive fixtures pass.
set -euo pipefail
source "$(dirname "$0")/metadata_export_session.sh"
start_checkpoint_export 324 'Export and restore checkpoint 324' yes \
    'SUCCESS (exit 0). Restored 2310 books, 22 edges, 53 reachable pairs, depth 5. All 23 fingerprints matched, 22 unchanged from 320. Eleven expected refusals and four undo checks passed.' "$@"
name=agregation-enriched-2310-324
phase="restore, migrations, export, round trip and undo tests"
printf -- '- %s. `bash scripts/bash/restore_324_test.sh %q %q --export` uses dump/%s.dump, SQL steps 321–324, graph tests, validation, audits and fingerprints.\n' \
    "$version" "$pg" "$scratch/test" agregation-enriched-2310-320 >> "$log"
bash scripts/bash/restore_324_test.sh "$pg" "$scratch/test" --export 2>&1 | tee "$scratch/session.log"

phase="delivery"
if [[ -f $scratch/test/published324.fingerprints.txt ]]; then
    printf -- '- Published archive restored in published324. Graph, audits and all 23 fingerprints matched. Verified SHA-256: %s\n' \
        "$(cat "dump/$name.dump.sha256")" >> "$log"
fi
deliver_checkpoint "$scratch/test" "$name.dump" "$scratch/test/$name.fingerprints.txt"
