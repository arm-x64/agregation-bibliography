# Checkpoint 400 execution journal

- 2027-01-02T07:41:08Z — python3 -B scripts/review/screen_400_high_edition_evidence.py > logs/metadata/400_high_edition_evidence.txt, exit 0; distinct unreviewed high-ID ISBN-identified edition records and prior evidence.
- 2027-01-02T07:41:47Z — python3 -B scripts/review/screen_400_sudoc_qualifiers.py > logs/metadata/400_sudoc_qualifiers.txt exit 0; prior authority records with explicit edition/printing qualifier rescanned.
- 2027-01-02T07:42:41Z — authority review confirmed two precise edition statements 2948 and 3054. Exact original row evidence forwarded to builder; 2631,2992,2679,3015,3043,3031,2995,3064,3203,2815,2505,3035,2994,2805 remain unchanged. See docs/400_high_edition_review.md.
- 2027-01-02T07:43:07Z — python3 -B scripts/review/check_date_edition_400_queue_root.py ../catalogue399-root.json and python3 -B scripts/review/update_400_documentation.py, exit 0. Frozen 6 notices, 3 years and 3 edition labels, zero ISBN; date queue 3288 keys, prior ISBN queue398 preserved.
- 2027-01-02 07:43:10 UTC — `bash scripts/bash/restore_400_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test400-root` started, base 86a71f59f1ae80250cedbea9b3d6f9d60f5e9da3.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 399, all 23 baseline fingerprints matched. SHA-256: 35b0f950bac44980c29ce3c6652402c9633f7a4650a891cd33fb9110f18d8b45  agregation-enriched-2320-400.dump.
- 2027-01-02 07:43:28 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02T07:40:41Z: python scripts/review/screen_400_remaining.py — SUCCESS.

- 2027-01-02T07:41:34Z: python scripts/review/inspect_400_sources.py 1136 371 547 341 1718 2948 3054 — SUCCESS.

- 2027-01-02T07:42:57Z: python scripts/review/build_metadata_400.py ../catalogue399-root.json — generation journal 400_generation.txt.

- 2027-01-02T07:42:57Z: python scripts/review/check_date_edition_400_queue.py ../catalogue399-root.json — ledger check 400_queue_check.txt.

- 2027-01-02T07:42:57Z: python scripts/review/build_400_sql_tests.py — generated guards/tests.

- 2027-01-02T07:43:25Z: bash scripts/bash/restore_400_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg400-metadata-review-final — exit 0.
- 2027-01-02T07:43:47Z — git diff --cached --check flagged trailing whitespace only in generated review TSV and qualifier report; sed -i s/[[:blank:]]+$// applied to those two reports only; no decisions, queue, SQL or test artifacts modified.

- 2027-01-02 07:44 UTC — source 3b1b03c8083674c62166cc7a0343029b1b308cc6; manifest 2786207d0c0db05d778c763c362b4404aae53bc8. CI [run](https://github.com/arm-x64/agregation-bibliography/actions/runs/53267852740) succeeded; python3 -B scripts/tests/catalogue_manifest_test.py and python3 -B scripts/review/catalogue_manifest.py succeeded, regenerated manifest byte identical, historical work unchanged.
- 07:46 UTC — [Synchronisation](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53267962915) succeeded; staging independently verified against checkpoint 399. [Promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53268097398) succeeded; Explorer commit 1bdb90f05295e664466a190c5a40742b94b5f4b9. 07:48 UTC: python3 -B scripts/review/verify_400_live.py ../catalogue399-root.json https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev exit 0; identical catalogue SHA-256 26b207408dc64e8ea0e025444c4d834cf3ee23a1509043c3149dd9070abc1fc2, graph f24184e0bbe29ef33c8eddc4683c65b4b27178a10919330e38543168fffdadeb. Exact 1238 years, 464 edition labels and 796 ISBN; 2320 books, 3221 sources, 107 edges, 267 paths depth6, 64 held subjects. No account or D1 changes.
