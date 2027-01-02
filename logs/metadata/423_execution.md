2027-01-02T11:50:26Z python3 -B scripts/review/screen_423_known_isbn.py exit 0; 229 candidates remaining after exclusions.
2027-01-02T11:51:15Z python3 -B scripts/review/check_423_known_isbn.py exit 0; 31 exact ISBN national queries.
2027-01-02T11:51:47Z — Web search: exact ISBN edition verification 748, 2994, 1535, 1529, 1251, 1057; verified national/academic/publisher entries, no eligible addition. Documented in docs/423_known_isbn_edition_review.md. No retail-only inference.
2027-01-02T11:51:56Z python3 -B scripts/review/check_date_edition_423_queue_root.py ../catalogue422-root.json exit 0
2027-01-02T11:51:56Z python3 -B scripts/review/update_423_documentation.py exit 0
- 2027-01-02 11:52:12 UTC — `bash scripts/bash/restore_423_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /tmp/test423-root` started, base da88d78d06feb7b35bd95fca4b8e6e951d333117.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 422, all 23 baseline fingerprints matched. SHA-256: a16003aa6b1f34e76142c9200e4934a9d533998943342794aac3242c12781b4a  agregation-enriched-2320-423.dump.
- 2027-01-02 11:52:28 UTC — publication validation exit 0. Reports retained in isolated scratch.
