- 2027-01-02 10:20:50 UTC: python3 -B scripts/review/screen_416_known_isbn.py exit 0.
- 2027-01-02 10:21:19 UTC: python3 -B scripts/review/check_416_known_isbn.py exit 0.
- 2027-01-02 10:21:42 UTC: python3 -B scripts/review/inspect_416_sources.py 557 538 1446 1034 703 601 2645 694 695 1038 487 320 852 133 exit 0.
- 2027-01-02 10:21:55 UTC: independent sources reviewed, docs/416_known_isbn_edition_review.md; three precise edition qualifiers forwarded. All ten national records resolved.

- 2027-01-02 10:22:17 UTC: python3 -B scripts/review/check_date_edition_416_queue_root.py ../catalogue415-root.json exit 2.

- 2027-01-02 10:22:25 UTC: correction: preceding exit2 happened at pre-copy cmp, agent used different research scripts; queue check not executed until below.

- 2027-01-02 10:22:25 UTC: python3 -B scripts/review/check_date_edition_416_queue_root.py ../catalogue415-root.json exit 0.

- 2027-01-02 10:22:28 UTC: python3 -B scripts/review/update_416_documentation.py exit 0.

- 2027-01-02 10:23:04 UTC: independent agent PG17.12 exit0, six expected rejection tests, artifacts preserved. See [agent execution](416_metadata_execution.md) and [test](416_metadata_test.txt).
- 2027-01-02 10:23:04 UTC — `bash scripts/bash/restore_416_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test416-root` started, base 029c8d00697fc616ba1b64873a4c4545b6b51b62.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 415, all 23 baseline fingerprints matched. SHA-256: 47ab20b89b6b390e2978afab5f082477bdbfb3f19969a89b6e892899ab66eb26  agregation-enriched-2320-416.dump.
- 2027-01-02 10:23:19 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02 10:23:26 UTC: git diff --cached --check initially returned exit2 for trailing whitespace in docs/416_metadata.md; removed whitespace only, no migration or dump change.
