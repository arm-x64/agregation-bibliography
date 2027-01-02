
- 2027-01-02T09:11:17Z: `python3 -B scripts/review/inspect_409_sources.py 1078 1077 1075 452 209 932 484 557` isolated catalogue source inspection exit 0.

- 2027-01-02T09:11:30Z: `python3 -B scripts/review/check_409_known_isbn.py` public Sudoc MARC query exit 0.

- 2027-01-02T09:12:35Z: `python3 -B scripts/review/check_date_edition_409_queue_root.py ../catalogue408-root.json` immutable verified baseline queue reconciliation exit 0.

- 2027-01-02T09:12:35Z: `python3 -B scripts/review/update_409_documentation.py` documentation generation exit 0.
2027-01-02T09:10:50Z exact final local object checkout success (initial fetch before root updated local clone failed); screen_409_new.py success.

2027-01-02T09:11:53Z inspect_409_sources.py 1272 1902 2725 1406 1313 and 2280 success; pdftotext -layout original Lyon PDF and grep exact line217 confirmed; prepare_409.py success.

2027-01-02T09:12:20Z generator/check/sql success; see 409_generation.txt 409_queue_check.txt.

2027-01-02T09:12:39Z external metadata queries documented in decisions and reviewed TSV.

2027-01-02T09:12:49Z restore_409_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg409-metadata-review-final exit0. All standalone validations passed.
- 2027-01-02 09:13:00 UTC — `bash scripts/bash/restore_409_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test409-root` started, base c0297ed27deb8e6fdc61e284078ce390cc4faad2.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 408, all 23 baseline fingerprints matched. SHA-256: 4ffede0bc368ebaa46527fd32feb70b513830e51f80bf8a87be9c5a9a74ee2b1  agregation-enriched-2320-409.dump.
- 2027-01-02 09:13:17 UTC — publication validation exit 0. Reports retained in isolated scratch.
