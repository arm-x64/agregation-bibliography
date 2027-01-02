
- 2027-01-02T08:51:01Z: python3 -B scripts/review/check_407_known_isbn.py exit 0. Exact ISBN source fields.

- 2027-01-02T08:51:33Z: python3 -B scripts/review/check_407_more_isbn.py exit 0.

- 2027-01-02T08:52:06Z: python3 -B scripts/review/inspect_407_sources.py 733 754 559 563 842 939 640 exit 0.

- 2027-01-02T08:52:17Z: python3 -B scripts/review/check_date_edition_407_queue_root.py ../catalogue406-root.json exit 0.

- 2027-01-02T08:52:17Z: python3 -B scripts/review/update_407_documentation.py exit 0.
2027-01-02T08:50:37Z screen_407_new.py success.

2027-01-02T08:51:35Z inspect_407_sources.py 2632 2701 2702 2925 2668 2737 641 642 643 2674 2675 2676 success; prepare_407.py success.

2027-01-02T08:52:00Z generator/check/sql success; see 407_generation.txt 407_queue_check.txt.

2027-01-02T08:52:06Z root last candidate939 incorporated before test, provisional output preserved. Final generator/check/sql success.

2027-01-02T08:52:26Z external metadata queries documented in decisions and reviewed TSV.

2027-01-02T08:52:40Z restore_407_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg407-metadata-review-final exit0. All standalone validations passed.
- 2027-01-02 08:52:51 UTC — `bash scripts/bash/restore_407_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test407-root` started, base 5a05da82ea9c68ef4d01e017eff085d530597527.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 406, all 23 baseline fingerprints matched. SHA-256: e09f1a9571e1fd257cc3cd19bca215f6e5f946ac1518563cc684b1786b159880  agregation-enriched-2320-407.dump.
- 2027-01-02 08:53:09 UTC — publication validation exit 0. Reports retained in isolated scratch.
