
- 2027-01-02T09:00:52Z: `python3 -B scripts/review/inspect_408_sources.py 1074 1300 1215 1528` isolated catalogue source inspection exit 0.

- 2027-01-02T09:00:57Z: `python3 -B scripts/review/check_408_known_isbn.py` public Sudoc MARC query exit 0.

- 2027-01-02T09:02:26Z: `python3 -B scripts/review/check_date_edition_408_queue_root.py ../catalogue407-root.json` immutable verified baseline queue reconciliation exit 0.

- 2027-01-02T09:02:26Z: `python3 -B scripts/review/update_408_documentation.py` documentation generation exit 0.
2027-01-02T09:00:47Z screen_408_new.py success.

2027-01-02T09:01:49Z inspect_408_sources.py 2020 2021 2022 2778 2574 2182 2293 success; prepare_408.py success.

2027-01-02T09:02:17Z generator/check/sql success; see 408_generation.txt 408_queue_check.txt.

2027-01-02T09:02:37Z external metadata queries documented in decisions and reviewed TSV.

2027-01-02T09:02:50Z restore_408_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg408-metadata-review-final exit0. All standalone validations passed.
- 2027-01-02 09:02:53 UTC — `bash scripts/bash/restore_408_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test408-root` started, base 3f4d1f9aa8873c96a5b3075dfc67c4a2fcd3ec79.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 407, all 23 baseline fingerprints matched. SHA-256: b8d4761c3d32610347fbed9270523df6009ad6e2becd9553bd987929189f0873  agregation-enriched-2320-408.dump.
- 2027-01-02 09:03:13 UTC — publication validation exit 0. Reports retained in isolated scratch.
