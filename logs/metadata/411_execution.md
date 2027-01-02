
- 2027-01-02T09:30:43Z: `python3 -B scripts/review/inspect_411_sources.py 9 1149 940 942 538 1446 1200 811` isolated catalogue source inspection exit 0.

- 2027-01-02T09:30:51Z: `python3 -B scripts/review/check_411_known_isbn.py` public Sudoc MARC query exit 0.

- 2027-01-02T09:32:15Z: `python3 -B scripts/review/check_date_edition_411_queue_root.py ../catalogue410-root.json` immutable verified baseline queue reconciliation exit 0.

- 2027-01-02T09:32:15Z: `python3 -B scripts/review/update_411_documentation.py` documentation generation exit 0.
2027-01-02T09:32:04Z prior artifacts locally committed 1a7c714; initial fetch exact SHA not available from parent clone until update; subsequent fetch/checkout verified. screen_411_new.py and inspect_411_sources.py successful; prepare_411.py successful.

2027-01-02T09:32:12Z generator/check/sql successful; exact frozen eight rows. External sources and raw review recorded.

2027-01-02T09:32:36Z restore_411_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg411-metadata-review-final exit0.
- 2027-01-02 09:32:48 UTC — `bash scripts/bash/restore_411_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test411-root` started, base 32a8e78269d0065107bf10abfb2f9266d7900e2f.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 410, all 23 baseline fingerprints matched. SHA-256: 235db53a1ea2e2cab9b6ce443e194d8c598007cd85ef0f8487e0d116adf2ba38  agregation-enriched-2320-411.dump.
- 2027-01-02 09:33:06 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02T09:33:12Z: initial copy of agent documentation was attempted before the file was ready; copied completed documentation subsequently, without changing frozen data.
