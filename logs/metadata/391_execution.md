# Checkpoint 391 publication

- 2027-01-02 05:00:44 UTC — Adapted independent validation, queue reconciliation, documentation and live verification scripts to source checkpoint 390, prior catalogue SHA-256 a34e4ebd612ba2f720fcb0d937d23caf90202b6416efa85f72dcfc2c97c6fcd4; pending frozen decisions.
- 2027-01-02 05:04:13 UTC — `python3 -B scripts/review/check_date_edition_391_queue.py ../catalogue390-root.json` SUCCESS: 12 records, 3 publication years, 10 edition labels, zero ISBN changes; 3288 keys, 2995 active/43 date holds/41 edition holds/209 additions.
- 2027-01-02 05:04:13 UTC — `python3 -B scripts/review/update_391_documentation.py` SUCCESS: README and guide updated. Counts 795 ISBN,1127 years,434 editions.
- 2027-01-02 05:04:13 UTC — `bash scripts/bash/restore_391_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test391-publish` started, base c8165a63a611f89014cd540d0f2a88d5385acab7.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 390, all 23 baseline fingerprints matched. SHA-256: 1dc74d52c7a6e2f96c3a4d1e1095ba33ade1102758f4cb6a49034ac4cc3622c4  agregation-enriched-2320-391.dump.
- 2027-01-02 05:04:29 UTC — publication validation exit 0. Reports retained in isolated scratch.
- 2027-01-02 05:04:44 UTC — Imported reviewed evidence and normalized trailing whitespace in new Sudoc log and new document only; clarified French translation published by Mir in Moscow; raw original retained separately.
