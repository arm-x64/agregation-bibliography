
- 2027-01-02T08:22:00Z: python3 -B scripts/review/inspect_404_sources.py 200 216 952 1068 1377 2032 2732 exit 0.

- 2027-01-02T08:22:01Z: downloaded four exact Sudoc XML notices (003470466, 058060561, 00362966X, 155324403) and reviewed fields 010, 200, 214, 454; curl exit 0. Local source snapshots retained, bibliographic evidence URLs in review.

- 2027-01-02T08:22:14Z: python3 -B scripts/review/check_date_edition_404_queue_root.py ../catalogue403-root.json exit 0.

- 2027-01-02T08:22:14Z: python3 -B scripts/review/update_404_documentation.py exit 0.

- 2027-01-02T08:23:13Z: saved original rejected-test generator and generated mutation fixture unchanged in scripts/tmp/404_failed_build_metadata_tests.py and scripts/tmp/404_failed_metadata_reject.sql. First standalone run was rejected for an unrelated-row mutation fixture; no data change. Corrected scripts pending successful rerun.

- 2027-01-02T08:20:27Z: python scripts/review/screen_404_remaining.py — SUCCESS.

- 2027-01-02T08:21:06Z: python scripts/review/inspect_404_sources.py — SUCCESS.

- 2027-01-02T08:22:04Z: python scripts/review/inspect_404_sources.py 200 1377 — SUCCESS.

- 2027-01-02T08:22:04Z: python scripts/review/build_metadata_404.py ../catalogue403-root.json — generation journal 404_generation.txt.

- 2027-01-02T08:22:05Z: python scripts/review/check_date_edition_404_queue.py ../catalogue403-root.json — ledger check 404_queue_check.txt.

- 2027-01-02T08:22:05Z: python scripts/review/build_404_sql_tests.py — generated guards/tests.

- 2027-01-02T08:22:20Z: bash scripts/bash/restore_404_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg404-metadata-review-final — exit 1.

- 2027-01-02T08:22:49Z: corrected test fixture generator pattern after exit 1 (not catalogue SQL); python scripts/review/build_404_sql_tests.py — SUCCESS.

- 2027-01-02T08:23:10Z: bash scripts/bash/restore_404_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg404-metadata-review-final-v2 — exit 0.
- 2027-01-02 08:23:18 UTC — `bash scripts/bash/restore_404_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test404-root` started, base fad0a032f15864716b645110ac8ff292acae7107.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 403, all 23 baseline fingerprints matched. SHA-256: 4420670a96bf9eca03e8261596db2f1d9e4a1f7ddaf137da3b47e850c24a6149  agregation-enriched-2320-404.dump.
- 2027-01-02 08:23:35 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02 08:24 UTC — source 402e9e6bdeb8deeb1d9d36e4b65ac89c3ab0ff26; manifest 9c1b48915b9d9ef542e081b3c64dcf4d4b879266. CI [run](https://github.com/arm-x64/agregation-bibliography/actions/runs/53271873701) succeeded; python3 -B scripts/tests/catalogue_manifest_test.py and python3 -B scripts/review/catalogue_manifest.py succeeded, regenerated manifest byte identical, historical work unchanged.
- 08:27 UTC — [Synchronisation](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53271963119) succeeded; staging independently verified against checkpoint 403. [Promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53272131779) succeeded; Explorer commit 417422045d564761821dfbf0cb00c59d909547b9. 08:27 UTC: python3 -B scripts/review/verify_404_live.py ../catalogue403-root.json https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev exit 0; identical catalogue SHA-256 e508b2836312781964c81cce9aaf9af32f12c1f51393b74ff082340a4c95e401, graph 7964d12fbbc4be75792c1b518d7aae4f91c8f7ccc5bb41c8134dedbad0c80d23. Exact 1242 years, 491 edition labels and 796 ISBN; 2320 books, 3221 sources, 107 edges, 267 paths depth6, 64 held subjects. No account or D1 changes.
