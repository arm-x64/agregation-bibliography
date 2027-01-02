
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

- 09:44:29 UTC: `python3 -B scripts/tests/catalogue_manifest_test.py` and `python3 -B scripts/review/catalogue_manifest.py` exit0; source c26ab58e6596d1785a5116730f28334279818b9a, manifest 1d9ed53c1402af2bb1b2bd50f9cc1e15e6245b8d, [manifest CI](https://github.com/arm-x64/agregation-bibliography/actions/runs/53280107793) success, local byte-identical, work unchanged.
- 09:48:09 UTC [sync](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53280397993) success; `python3 -B scripts/review/verify_412_live.py ../catalogue411-root.json https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` verified staging. 09:49:47 UTC [promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53280551531) success; same verification script with `https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` exit0, catalogue SHA 79c6a36f2101cb97fe0e273a851ff763c5036bb7eff11d170958896bcfd5ea1b, graph SHA 9a8a5caa7e8d7b8b41323bdef8c7174e2a5a1d0a492aa38c6e79236cdbfb8f96 identical all three. 2320/3221/107/267/depth6, 1260 years, 542 editions,796 ISBN,64 subjects NULL. No D1 writes or stock changes. IE synced 0fd3fe2d20063c6e3d3843c170da08446f935f82.
