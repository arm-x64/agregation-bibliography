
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
