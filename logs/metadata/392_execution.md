# Checkpoint 392 publication

- 2027-01-02 05:20:56 UTC — Adapted independent validation, queue reconciliation, documentation and live verification scripts to source checkpoint 391, prior catalogue SHA-256 7acd109fcbcbed78fd52fc379322a10141fc40b1f1f8fa2ffd3049d788ae3cdf; pending frozen decisions.
- 2027-01-02 05:21:48 UTC — `python3 -B scripts/review/screen_392_historical_source.py ../catalogue391-root.json` exit 0; 38 sole historical source year candidates, read-only. Source exact facts checked by pdftotext and publisher/institutional catalogues.
- 2027-01-02 05:24:34 UTC — `python3 -B scripts/review/check_date_edition_392_queue.py ../catalogue391-root.json` exit 0.
- 2027-01-02 05:24:34 UTC — `python3 -B scripts/review/update_392_documentation.py` exit 0; 5 publication years and 7 edition labels, 11 affected books, 795 ISBN, 1132 years, 441 editions.
- 2027-01-02 05:24:34 UTC — `bash scripts/bash/restore_392_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test392-publish` started, base 6defda8f59d3e5f02bd285d4430398be55bbf3c1.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 391, all 23 baseline fingerprints matched. SHA-256: 04b5cd7f429e989f26f40c89270cb9e5005743d4805410f322629d683c32c85b  agregation-enriched-2320-392.dump.
- 2027-01-02 05:24:54 UTC — publication validation exit 0. Reports retained in isolated scratch.
- 2027-01-02 05:25:03 UTC — Agent independent PG17.12 report: exit 0, six expected rejection tests, 21+23 fingerprints; staged publication evidence normalized for trailing whitespace (raw local retained), no change to frozen CSV/queue/dump.
