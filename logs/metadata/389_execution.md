# Checkpoint 389 publication

- 2027-01-02 04:20:59 UTC — Prepared independent test, live verification and queue reconciliation by adapting checkpoint 388 scripts to verified baseline 388, SHA-256 dbc997ea28548bf30e70d1509344f4e5a96a4c21fbed91dc295366d19a53f8f0; successful creation; pending frozen decisions.
- 2027-01-02 04:24:16 UTC — `python3 -B scripts/review/check_date_edition_389_queue.py ../catalogue388-root.json` SUCCESS: 9 records, 1 publication year, 9 edition labels, zero ISBN changes; 3288 keys, 3045 active/38 date holds/27 edition holds/178 additions.
- 2027-01-02 04:24:16 UTC — `python3 -B scripts/review/update_389_documentation.py` SUCCESS: README and guide updated. Counts 795 ISBN,1119 years,411 editions.
- 2027-01-02 04:24:16 UTC — `bash scripts/bash/restore_389_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test389-publish` started, base 4bfbcf4bc47f8c60f51e48e70b3126d1f6177d70.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 388, all 23 baseline fingerprints matched. SHA-256: 67f8c97c34e96ffecf5fac288675e7acff753a7e2b44684dd2f5809faabe3072  agregation-enriched-2320-389.dump.
- 2027-01-02 04:24:36 UTC — publication validation exit 0. Reports retained in isolated scratch.
- 2027-01-02 04:24:46 UTC — Imported reviewed evidence and normalized trailing whitespace in two new authority logs only; raw originals retained separately.
