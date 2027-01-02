# Checkpoint 390 publication

- 2027-01-02 04:41:15 UTC — Adapted independent validation, queue reconciliation, documentation and live verification scripts to source checkpoint 389, prior catalogue SHA-256 875e3f713118e22130ee84aee37593d8a6def802700210b4e4604a8984a50466; pending frozen decisions.
- 2027-01-02 04:44:10 UTC — `python3 -B scripts/review/screen_390_note_fields.py ../catalogue389-root.json` SUCCESS; read-only existing notes lexical screen, candidates not decisions, exact original evidence still required.
- 2027-01-02 04:44:48 UTC — `python3 -B scripts/review/check_date_edition_390_queue.py ../catalogue389-root.json` SUCCESS: 14 records, 5 publication years, 13 edition labels, zero ISBN changes; 3288 keys, 3012 active/43 date holds/37 edition holds/196 additions.
- 2027-01-02 04:44:48 UTC — `python3 -B scripts/review/update_390_documentation.py` SUCCESS: README and guide updated. Counts 795 ISBN,1124 years,424 editions.
- 2027-01-02 04:45:09 UTC — `bash scripts/bash/restore_390_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test390-publish` started, base 6d343f414a54c1fb346360e721f9049cec13167b.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 389, all 23 baseline fingerprints matched. SHA-256: cf1ebe6967b3558f4668689e0a1a8633ddbd53c0433484f72b41bb75ae12acfa  agregation-enriched-2320-390.dump.
- 2027-01-02 04:45:28 UTC — publication validation exit 0. Reports retained in isolated scratch.
- 2027-01-02 04:45:40 UTC — Imported reviewed evidence and normalized trailing whitespace in new Sudoc log only; raw originals retained separately.
