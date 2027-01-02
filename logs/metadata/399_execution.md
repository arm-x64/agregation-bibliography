# Checkpoint 399 execution journal

- 2027-01-02T07:30:20Z — Python screening: python3 -B scripts/review/screen_399_remaining.py > logs/metadata/399_remaining_candidates.txt, exit 0; read-only remaining high IDs after accepted and held rows in 395–398.
- 2027-01-02T07:30:34Z — python3 -B scripts/review/screen_399_isbn_editions.py > logs/metadata/399_high_isbn_editions.txt, exit 0; read-only additional cohort.
- 2027-01-02T07:32:36Z — reviewed 50 remaining high IDs; new authority checks 2788 and 2727–31 support continued holds, two explicit edition numbers for 2735 and 3024 passed exact original citations and existing ISBN cross-check, forwarded to lot builder. See docs/399_high_id_review.md. No ISBN transfer.
- 2027-01-02T07:33:04Z — python3 -B scripts/review/check_date_edition_399_queue_root.py ../catalogue398-root.json and python3 -B scripts/review/update_399_documentation.py, exit 0. Frozen 9 notices, 6 years and 6 edition labels, zero ISBN; date queue 3288 keys, prior ISBN queue398 preserved.
- 2027-01-02 07:33:07 UTC — `bash scripts/bash/restore_399_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test399-root` started, base 509644d4649d2582ddfa824fac7bb5fffa064ea3.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 398, all 23 baseline fingerprints matched. SHA-256: d949ee22445b4804ad5a38e5cef05c62b9f62ad1eb782f71a166208e63b49abb  agregation-enriched-2320-399.dump.
- 2027-01-02 07:33:25 UTC — publication validation exit 0. Reports retained in isolated scratch.

2027-01-02T07:31:34Z inspect candidate fields; python scripts/review/inspect_399_candidates.py 25 223 1810 1827 1868 1871 2323 392 401 58 3024 2735 372 383 1905 exit0. Baseline 509644d.

2027-01-02T07:31:34Z inspect_399_sources.py 25 223 1810 1827 1868 1871 2323 392 401 58 3024 2735 372 383 1905 exit 0. Read-only original CSV citations, repaired preferred.

2027-01-02T07:32:38Z prepare_399_builders.py exit 0.

2027-01-02T07:32:44Z build_metadata_399.py ../catalogue398-root.json exit 0.

2027-01-02T07:32:44Z build_399_sql_tests.py exit 0.

2027-01-02T07:32:44Z check_date_edition_399_queue.py exit 0.

2027-01-02T07:33:10Z scripts/bash/restore_399_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg399-metadata-review-final exit 0 (log 399_pg17_tests.txt).

- 2027-01-02 07:34 UTC — source d56ed8bb717cf22330b5160e924e5edc035b6381; manifest 4820c16a3a764d78fbb362dcc47ec23b39df2a8d. CI [run](https://github.com/arm-x64/agregation-bibliography/actions/runs/53266841600) succeeded; python3 -B scripts/tests/catalogue_manifest_test.py and python3 -B scripts/review/catalogue_manifest.py succeeded, regenerated manifest byte identical, historical work unchanged.
- 07:36 UTC — [Synchronisation](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53266916291) succeeded; staging independently verified against checkpoint 398. [Promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53267074503) succeeded; Explorer commit 281aa46cff258f6d40936b422cedc20ac3f51389. 07:37 UTC: python3 -B scripts/review/verify_399_live.py ../catalogue398-root.json https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev exit 0; identical catalogue SHA-256 ed4146615a6b2bb101990dd8fa8a247e44ba08e5dbe196a947d9e951ae1b079c, graph fa22e21df2083e6dd8fa584541d54d6e9bd228255dd9e6978434fa014138d3be. Exact 1235 years, 461 edition labels and 796 ISBN; 2320 books, 3221 sources, 107 edges, 267 paths depth6, 64 held subjects. No account or D1 changes.
