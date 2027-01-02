- 2027-01-02 10:11:54 UTC: python3 -B scripts/review/inspect_415_sources.py 563 452 725 726 1476 2992 1215 1685 1697 2218 2899 1944 exit 0.
- 2027-01-02 10:11:58 UTC: python3 -B scripts/review/check_415_known_isbn.py exit 0.
- 2027-01-02 10:12:38 UTC: independent exact edition review documented in docs/415_known_isbn_edition_review.md; 563 and 1476 new evidence, forwarded to lot reviewer. Ten exact national ISBN requests resolved, no other supported ordinal.

- 2027-01-02 10:12:44 UTC: python3 -B scripts/review/check_date_edition_415_queue_root.py ../catalogue414-root.json exit 0.

- 2027-01-02 10:12:47 UTC: python3 -B scripts/review/update_415_documentation.py exit 0.

- 2027-01-02 10:13:32 UTC: independent agent PG17.12 exit0, six expected rejection tests, artifacts preserved. See [agent execution](415_metadata_execution.md) and [test](415_metadata_test.txt). Added exact preserved 414 translation screening log from isolated c731197; no previous catalogue changes.
- 2027-01-02 10:13:32 UTC — `bash scripts/bash/restore_415_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test415-root` started, base d09dfcf4e1c8e3bfa4757a59f7739d747af47064.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 414, all 23 baseline fingerprints matched. SHA-256: 502896e2f374dcbf9ece700897ea7e02ef2eba0d8ec0d5c01586d411a10942e0  agregation-enriched-2320-415.dump.
- 2027-01-02 10:13:49 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02 10:13:58 UTC: git diff --cached --check initially returned exit2 for trailing whitespace in docs/415_known_isbn_edition_review.md; removed whitespace only, no migration or dump change.

- 10:14:40 UTC: `python3 -B scripts/tests/catalogue_manifest_test.py` and `python3 -B scripts/review/catalogue_manifest.py` exit0; source 7cae1bf65e2729ef005b4c1f6e270596d999400c, manifest 1dbfa0189ef763942d282f6ebbcc8c1b493c889b, [manifest CI](https://github.com/arm-x64/agregation-bibliography/actions/runs/53283236154) success, local byte-identical, work unchanged.
- 10:16:36 UTC [sync](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53283359547) success; `python3 -B scripts/review/verify_415_live.py ../catalogue414-root.json https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` verified staging. 10:18:22 UTC [promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53283510099) success; same verification script with `https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` exit0, catalogue SHA f530529869b400ccd1ec275966a6a637544708293fdfcbd3861951f633a1deb5, graph SHA 9520fdbb9f5e2687f3ce734ff278462d7a673ac70c36d199bb80c2c878329127 identical all three. 2320/3221/107/267/depth6, 1261 years, 576 editions,796 ISBN,64 subjects NULL. No D1 writes or stock changes. IE synced f228ace5516b013019ca01c60ef46b9143e29594.
