# Checkpoint 394 publication

- 2027-01-02 06:01:00 UTC — Adapted independent validation, queue reconciliation, documentation and live verification scripts to source checkpoint 393, prior catalogue SHA-256 bc99dad9cbc9d2b3029ebde81bb13f3703f662149f773bc48360504fa90bec2e; pending frozen decisions.
- 2027-01-02 06:01:14 UTC — `bash scripts/review/fetch_394_jury_reports.sh ../jury394-evidence` exit 0. Public 2004/2006 jury reports, read-only isolated text extraction; no protected content republished.
- 2027-01-02 06:01:39 UTC — `python3 -B scripts/review/screen_394_jury_report.py ../catalogue393-root.json ../jury394-evidence` exit 0. 75 candidate row comparisons; not decisions.
- 2027-01-02 06:03:48 UTC — `python3 -B scripts/review/check_date_edition_394_queue.py ../catalogue393-root.json` exit 0.
- 2027-01-02 06:03:48 UTC — `python3 -B scripts/review/update_394_documentation.py` exit 0; 12 publication years and 1 edition label, 13 affected books, 795 ISBN, 1169 years, 444 editions.
- 2027-01-02 06:03:48 UTC — `bash scripts/bash/restore_394_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test394-publish` started, base f6656e19b95d6a5db0c18db3294d673095f01cf9.
- 2027-01-02 06:04:04 UTC — `python3 -B scripts/review/screen_394_edition_qualified_years.py ../catalogue393-root.json` exit 0. 31 candidates with explicit existing edition label and missing year without ISBN; next review only.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 393, all 23 baseline fingerprints matched. SHA-256: f62ed636a24f69afafb0a8e6024b7fc682ec049c39501121fda42321e7549014  agregation-enriched-2320-394.dump.
- 2027-01-02 06:04:08 UTC — publication validation exit 0. Reports retained in isolated scratch.
- 2027-01-02 06:04:18 UTC — Agent independent PG17.12 report: intermediate superseded run failed when candidate set was regenerated, final isolated run exit 0 with six expected rejection tests, 21+23 fingerprints; exact final decisions verified independently.
