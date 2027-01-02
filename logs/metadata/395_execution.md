# Checkpoint 395 publication

- 2027-01-02 06:20:34 UTC — Adapted independent validation, queue reconciliation, documentation and live verification scripts to source checkpoint 394, prior catalogue SHA-256 7cbb515d84ff6eacc57da7fec3fb1558051d16a509f704b284f3cc06e7153a8f; pending frozen decisions.
- 2027-01-02 06:21:09 UTC — `python3 -B scripts/review/check_395_original_courses.py ../course395-evidence` exit 0. Exact archived linked academic PDFs checked with SHA and first page; raw private scratch, summarized factual evidence only.
- 2027-01-02 06:21:25 UTC — `python3 -B scripts/review/screen_395_poly_links.py` exit 0. Exact relevant archived PDF links only.
- 2027-01-02 06:23:08 UTC — `python3 -B scripts/review/check_date_edition_395_queue.py ../catalogue394-root.json` exit 0.
- 2027-01-02 06:23:09 UTC — `python3 -B scripts/review/update_395_documentation.py` exit 0; 17 publication years, 17 affected books, 795 ISBN, 1186 years, 444 editions.
- 2027-01-02 06:23:09 UTC — `bash scripts/bash/restore_395_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test395-publish` started, base be4206d6bdc961422b9b6df1be5f2e978759d7ad.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 394, all 23 baseline fingerprints matched. SHA-256: e1a26cad6b38e9b411c65c31fe79d340d117ff40f2058a09eda81a6b9dc357a3  agregation-enriched-2320-395.dump.
- 2027-01-02 06:23:25 UTC — publication validation exit 0. Reports retained in isolated scratch.
- 2027-01-02 06:23:31 UTC — Agent independent PG17.12 report: exit 0 with six expected rejection tests, 21+23 fingerprints; exact final decisions verified independently.
