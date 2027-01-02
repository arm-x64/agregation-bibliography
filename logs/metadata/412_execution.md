
- 2027-01-02T09:41:20Z: `python3 -B scripts/review/inspect_412_sources.py 803 1371 1693 1210 1349 3043 1063 2679 898 2179` isolated catalogue source inspection exit 0.

- 2027-01-02T09:41:32Z: `python3 -B scripts/review/check_412_known_isbn.py` public Sudoc MARC query exit 0.

- 2027-01-02T09:42:37Z: `python3 -B scripts/review/check_date_edition_412_queue_root.py ../catalogue411-root.json` immutable verified baseline queue reconciliation exit 0.

- 2027-01-02T09:42:37Z: `python3 -B scripts/review/update_412_documentation.py` documentation generation exit 0.
2027-01-02T09:41:54Z prior artifacts locally committed dd2e5ff; initial exact fetch unavailable until parent clone update; subsequent fetch/checkout successful. screen_412_new.py, inspect_412_sources.py 150 151 1312 644 745 786 2557 and 388 445 421, prepare_412.py successful.

2027-01-02T09:42:32Z inspect_412_sources.py 898, generator/check/sql successful; exact frozen nine rows. External sources and raw review recorded.

2027-01-02T09:42:39Z restore_412_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg412-metadata-review-final exit1.

2027-01-02T09:43:00Z first test failed: publisher negative mutation was a no-op on Vuibert target898. Preserved failure test output, generated fixture, generator under logs/metadata. Rebuilt same frozen SQL/data, changed publisher fixture to append test suffix.

2027-01-02T09:43:18Z fresh restore_412_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg412-metadata-review-fixed exit0.
- 2027-01-02 09:43:25 UTC — `bash scripts/bash/restore_412_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test412-root` started, base ddb0faf92fe3703dbc05aead4371eb912757acc0.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 411, all 23 baseline fingerprints matched. SHA-256: 939ec87b448f2949c0cc5a6f6bd8ecf9cb551f5b7bace43d8a69db0155a5553d  agregation-enriched-2320-412.dump.
- 2027-01-02 09:43:40 UTC — publication validation exit 0. Reports retained in isolated scratch.
