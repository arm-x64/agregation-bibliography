
- 2027-01-02T08:31:16Z: python3 -B scripts/review/check_405_translation_origins.py exit 0. Exact ISBN source fields in 405_translation_origins.txt.

- 2027-01-02T08:32:12Z: python3 -B scripts/review/inspect_405_sources.py 681 228 849 2732 789 1381 2032 exit 0.

- 2027-01-02T08:32:43Z: python3 -B scripts/review/check_date_edition_405_queue_root.py ../catalogue404-root.json exit 0.

- 2027-01-02T08:32:43Z: python3 -B scripts/review/update_405_documentation.py exit 0.

2027-01-02T08:31:07Z screen_405_new.py success; queue404 projection404 read-only.

2027-01-02T08:32:13Z prepare_405.py success.

2027-01-02T08:32:33Z generator/check/sql success; see 405_generation.txt 405_queue_check.txt.

2027-01-02T08:33:03Z inspect_405_sources.py 161 284 2213 2192 2740 2741 2742 2545 2546 2547 2647 success, output 405_raw_sources.txt; external metadata queries documented in decisions and reviewed TSV.

2027-01-02T08:33:08Z restore_405_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg405-metadata-review-final exit0. All standalone validations passed.
- 2027-01-02 08:33:26 UTC — `bash scripts/bash/restore_405_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test405-root` started, base 3b1be28623aacc0b24049a48ab3940c9bbe60de2.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 404, all 23 baseline fingerprints matched. SHA-256: 905d588015a8e94bd008c849552db2de1e199244eeb4e26b8e7bf93d69cd3f51  agregation-enriched-2320-405.dump.
- 2027-01-02 08:33:43 UTC — publication validation exit 0. Reports retained in isolated scratch.
