- 2027-01-02 10:01:22 UTC: python3 -B scripts/review/screen_414_known_isbn.py exit 0. Candidates known ISBN edition A_REVOIR, previous TSV decisions excluded.
- 2027-01-02 10:02:48 UTC: python3 -B scripts/review/inspect_414_sources.py 1817 2493 478 479 787 2796 2797 899 1378 1383 1292 1396 234 2559 1138 2218 1944 1676 2422 exit 0.
- 2027-01-02 10:03:07 UTC: independent publisher evidence review completed, docs/414_known_isbn_edition_review.md. Two exact ISBN ordinal decisions 1817/2493 forwarded for frozen 414 lot; ten other known ISBN clusters held without ordinal. No new ISBN/year.

- 2027-01-02 10:03:29 UTC: python3 -B scripts/review/check_date_edition_414_queue_root.py ../catalogue413-root.json exit 0.

- 2027-01-02 10:03:32 UTC: python3 -B scripts/review/update_414_documentation.py exit 0.

- 2027-01-02 10:04:05 UTC: independent agent PG17.12 exit0, six expected rejection tests, artifacts preserved. See [agent execution](414_metadata_execution.md) and [test](414_metadata_test.txt).
- 2027-01-02 10:04:05 UTC — `bash scripts/bash/restore_414_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test414-root` started, base acc515c8318c53e36ff587c4d05df13fbf10c34e.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 413, all 23 baseline fingerprints matched. SHA-256: f9f7bfd5ffce297c1c4c09e42afad2350b8ed34f8703e6995e5c3dd432310f55  agregation-enriched-2320-414.dump.
- 2027-01-02 10:04:24 UTC — publication validation exit 0. Reports retained in isolated scratch.
