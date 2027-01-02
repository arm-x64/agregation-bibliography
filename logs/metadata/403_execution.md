
- 2027-01-02T08:11:09Z: python3 -B scripts/review/inspect_403_sources.py 707 851 3153 452 680 729 1075 1077 1078 1529 2032 2179 2569 2588 2817 > logs/metadata/403_root_sources.txt exit 0. Read-only source matching.

- 2027-01-02T08:11:51Z: fetched exact Sudoc XML 08454032X and 028684117, exit 0; titles, original translation, ISBN and 1986 verified, saved XML for audit.

- 2027-01-02T08:12:23Z: python3 -B scripts/review/check_date_edition_403_queue_root.py ../catalogue402-root.json exit 0.

- 2027-01-02T08:12:23Z: python3 -B scripts/review/update_403_documentation.py exit 0.

- 2027-01-02T08:10:46Z: python scripts/review/screen_403_remaining.py — SUCCESS.

- 2027-01-02T08:10:57Z: python scripts/review/inspect_403_sources.py — SUCCESS.

- 2027-01-02T08:11:39Z: python scripts/review/inspect_403_sources.py 707 729 851 — SUCCESS.

- 2027-01-02T08:12:10Z: python scripts/review/build_metadata_403.py ../catalogue402-root.json — generation journal 403_generation.txt.

- 2027-01-02T08:12:11Z: python scripts/review/check_date_edition_403_queue.py ../catalogue402-root.json — ledger check 403_queue_check.txt.

- 2027-01-02T08:12:11Z: python scripts/review/build_403_sql_tests.py — generated guards/tests.

- 2027-01-02T08:12:38Z: bash scripts/bash/restore_403_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg403-metadata-review-final — exit 0.
- 2027-01-02 08:12:48 UTC — `bash scripts/bash/restore_403_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test403-root` started, base 2f1e7699e4a3eb78068e75123e6dc614cfead566.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 402, all 23 baseline fingerprints matched. SHA-256: a8a18a724a0c0a9b0c44dc392b750cfa180bdd9e4b9b938b9b505f1c51f2caa9  agregation-enriched-2320-403.dump.
- 2027-01-02 08:13:05 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02 08:14 UTC — source 92164e2c731fed8e8261ed34f73943c3fe3edd01; manifest 63e731b39148d868c8f5c311024a0e0b7924adf8. CI [run](https://github.com/arm-x64/agregation-bibliography/actions/runs/53270769747) succeeded; python3 -B scripts/tests/catalogue_manifest_test.py and python3 -B scripts/review/catalogue_manifest.py succeeded, regenerated manifest byte identical, no nested alternates warnings in independent checkout, historical work unchanged.
- 08:17 UTC — [Synchronisation](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53270849912) succeeded; staging independently verified against checkpoint 402. [Promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53271018325) succeeded; Explorer commit 0797606e6abd84b0c9116be1ff65ab331c271b59. 08:17 UTC: python3 -B scripts/review/verify_403_live.py ../catalogue402-root.json https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev exit 0; identical catalogue SHA-256 6a6fe7b486897e89e2e43d5e0862bf330a1fb07e899179dc93dcee7d7865990c, graph 08d06a02b2c166d34d1f679f506fe940fbe40e6d08b55e4b56043e0088d407c3. Exact 1240 years, 486 edition labels and 796 ISBN; 2320 books, 3221 sources, 107 edges, 267 paths depth6, 64 held subjects. No account or D1 changes.
