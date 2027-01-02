2027-01-02T12:01:14Z python3 -B scripts/review/screen_424_known_isbn.py exit 0; 198 candidates remaining after exclusions
2027-01-02T12:01:59Z python3 -B scripts/review/check_424_known_isbn.py exit 0; 31 exact ISBN national queries.
2027-01-02T12:02:12Z — focused web search 839, 1036, 1037, 800; publisher corroboration without edition ordinal, no decision. Documented in docs/424_known_isbn_edition_review.md.
2027-01-02T12:02:23Z python3 -B scripts/review/check_date_edition_424_queue_root.py ../catalogue423-root.json exit 0
2027-01-02T12:02:23Z python3 -B scripts/review/update_424_documentation.py exit 0
- 2027-01-02 12:02:43 UTC — `bash scripts/bash/restore_424_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /tmp/test424-root` started, base 4b1243518864e29bcd4c41b9d33da7b16839c041.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 423, all 23 baseline fingerprints matched. SHA-256: 3b4bc14f89eea7b07958d09b3d8921b2f3511e52a89ed46613bd172c5191d46b  agregation-enriched-2320-424.dump.
- 2027-01-02 12:03:01 UTC — publication validation exit 0. Reports retained in isolated scratch.
