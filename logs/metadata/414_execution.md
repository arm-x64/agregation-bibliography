- 2027-01-02 10:01:22 UTC: python3 -B scripts/review/screen_414_known_isbn.py exit 0. Candidates known ISBN edition A_REVOIR, previous TSV decisions excluded.
- 2027-01-02 10:02:48 UTC: python3 -B scripts/review/inspect_414_sources.py 1817 2493 478 479 787 2796 2797 899 1378 1383 1292 1396 234 2559 1138 2218 1944 1676 2422 exit 0.
- 2027-01-02 10:03:07 UTC: independent publisher evidence review completed, docs/414_known_isbn_edition_review.md. Two exact ISBN ordinal decisions 1817/2493 forwarded for frozen 414 lot; ten other known ISBN clusters held without ordinal. No new ISBN/year.

- 2027-01-02 10:03:29 UTC: python3 -B scripts/review/check_date_edition_414_queue_root.py ../catalogue413-root.json exit 0.

- 2027-01-02 10:03:32 UTC: python3 -B scripts/review/update_414_documentation.py exit 0.

- 2027-01-02 10:04:05 UTC: independent agent PG17.12 exit0, six expected rejection tests, artifacts preserved. See [agent execution](414_metadata_execution.md) and [test](414_metadata_test.txt).
- 2027-01-02 10:04:05 UTC — `bash scripts/bash/restore_414_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test414-root` started, base acc515c8318c53e36ff587c4d05df13fbf10c34e.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 413, all 23 baseline fingerprints matched. SHA-256: f9f7bfd5ffce297c1c4c09e42afad2350b8ed34f8703e6995e5c3dd432310f55  agregation-enriched-2320-414.dump.
- 2027-01-02 10:04:24 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 10:05:10 UTC: `python3 -B scripts/tests/catalogue_manifest_test.py` and `python3 -B scripts/review/catalogue_manifest.py` exit0; source bd68454a0b448ec055d2d3d104b1cbd25a359a14, manifest 0e88314f496d0800a685fe35234b67c4480c290e, [manifest CI](https://github.com/arm-x64/agregation-bibliography/actions/runs/53282223683) success, local byte-identical, work unchanged.
- 10:07:18 UTC [sync](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53282369263) success; `python3 -B scripts/review/verify_414_live.py ../catalogue413-root.json https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` verified staging. 10:09:09 UTC [promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53282523857) success; same verification script with `https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` exit0, catalogue SHA b0c75d597a5b20d4ffe39fd89b7338935c43e71f653e218f749a70bcf03da5e1, graph SHA 57e5fe0dbb604d0c21740e49ca834a733024b8aaba5f54720311d3bd666049ae identical all three. 2320/3221/107/267/depth6, 1261 years, 566 editions,796 ISBN,64 subjects NULL. No D1 writes or stock changes. IE synced 87e1f79fd9aadba383dabdc58f5d99c336801491.
