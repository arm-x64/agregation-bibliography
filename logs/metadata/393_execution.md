# Checkpoint 393 publication

- 2027-01-02 05:40:25 UTC — Adapted independent validation, queue reconciliation, documentation and live verification scripts to source checkpoint 392, prior catalogue SHA-256 a840591faa62190f3e1e040441a8e5b891c5419a583d9d1482d036ed556cdf91; pending frozen decisions.
- 2027-01-02 05:40:36 UTC — `python3 -B scripts/review/screen_393_single_year_holds.py ../catalogue392-root.json` exit 0; 138 single-year lexical candidates only.
- 2027-01-02 05:43:09 UTC — `python3 -B scripts/review/check_date_edition_393_queue.py ../catalogue392-root.json` exit 0.
- 2027-01-02 05:43:09 UTC — `python3 -B scripts/review/update_393_documentation.py` exit 0; 25 publication years and 2 edition labels, 25 affected books, 795 ISBN, 1157 years, 443 editions.
- 2027-01-02 05:43:09 UTC — `bash scripts/bash/restore_393_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test393-publish` started, base 64977e79b37078f9bc7581eff5fe3564e9cfe220.
- 2027-01-02 05:43:15 UTC — publication validation exit 3. Reports retained in isolated scratch.
- 2027-01-02 05:43:15 UTC — First independent restore test failed: metadata temporary table required non-NULL subject; book 503 has a legitimately unclassified subject. No committed changes; isolated cluster shut down. Correcting temporary schema and canonical NULL representation while retaining existing subject identity and tests; re-run required.
- 2027-01-02 05:44:18 UTC — `python3 -B scripts/review/build_393_sql_tests.py` exit 0 after nullable subject guard correction and canonical coalesce; preserves EXCEPT identity check for NULL.
- 2027-01-02 05:44:19 UTC — Reconciled corrected evidence CSV/queue; `python3 -B scripts/review/check_date_edition_393_queue.py ../catalogue392-root.json` exit 0.
- 2027-01-02 05:44:19 UTC — `bash scripts/bash/restore_393_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test393-publish-final` started, base 64977e79b37078f9bc7581eff5fe3564e9cfe220.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 392, all 23 baseline fingerprints matched. SHA-256: 0033683d01fb359a91c629f5526b088234bbc916c3efc6cbfb6d2764977bf5fa  agregation-enriched-2320-393.dump.
- 2027-01-02 05:44:38 UTC — publication validation exit 0. Reports retained in isolated scratch.
- 2027-01-02 05:44:48 UTC — Agent independent PG17.12 report: initial failure and corrected rerun exit 0, six expected rejection tests, 21+23 fingerprints; exact SQL/CSV/queue identical in both validations; neutral formatting normalization only, raw evidence retained locally.
