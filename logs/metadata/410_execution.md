
- 2027-01-02T09:20:24Z: `python3 -B scripts/review/inspect_410_sources.py 789 1381 2983 2909 950 951 1617 696` isolated catalogue source inspection exit 0.

- 2027-01-02T09:20:31Z: `python3 -B scripts/review/check_410_known_isbn.py` public Sudoc MARC query exit 0.

- 2027-01-02T09:21:54Z: `python3 -B scripts/review/check_date_edition_410_queue_root.py ../catalogue409-root.json` immutable verified baseline queue reconciliation exit 0.

- 2027-01-02T09:21:54Z: `python3 -B scripts/review/update_410_documentation.py` documentation generation exit 0.
2027-01-02T09:20:11Z screen_410_new.py success.

2027-01-02T09:21:04Z inspect_410_sources.py 753 2767 2768 2858 2909 830 2837 2672 2673 success; prepare_410.py success.

2027-01-02T09:21:34Z generator/check/sql success; see 410_generation.txt 410_queue_check.txt.

2027-01-02T09:21:40Z root last candidate1720 incorporated before test, provisional output preserved. Final generator/check/sql success.

2027-01-02T09:22:04Z external metadata queries documented in decisions and reviewed TSV.

2027-01-02T09:22:15Z restore_410_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg410-metadata-review-final exit0. All standalone validations passed.
- 2027-01-02 09:22:24 UTC — `bash scripts/bash/restore_410_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test410-root` started, base 2dde244cc14e65ac78716ea59f51ea0c50f36bcf.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 409, all 23 baseline fingerprints matched. SHA-256: cf4ca023ab3e6ffb2a5a6a86c1edb77d3b97a2d44115fc3f46a1ef267c8a86f8  agregation-enriched-2320-410.dump.
- 2027-01-02 09:22:42 UTC — publication validation exit 0. Reports retained in isolated scratch.
