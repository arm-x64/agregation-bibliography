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
