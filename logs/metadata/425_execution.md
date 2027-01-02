2027-01-02T12:10:27Z python3 -B scripts/review/screen_425_known_isbn.py exit 0; 167 candidates remaining after exclusions
2027-01-02T12:11:15Z python3 -B scripts/review/check_425_known_isbn.py exit 0; 30 exact ISBN national queries.
2027-01-02T12:11:27Z — focused web searches 1669, 1663, 1707, 1826, 1442, 1344, 1240; independent publisher and author evidence reviewed, no eligible ordinal, documented in docs/425_known_isbn_edition_review.md.
2027-01-02T12:12:03Z python3 -B scripts/review/check_date_edition_425_queue_root.py ../catalogue424-root.json exit 0
2027-01-02T12:12:03Z python3 -B scripts/review/update_425_documentation.py exit 0
- 2027-01-02 12:12:23 UTC — `bash scripts/bash/restore_425_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /tmp/test425-root` started, base a4cd2f88b99bb8d15bf2bf159c1112842678ca1f.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 424, all 23 baseline fingerprints matched. SHA-256: d3da733817132b2ca8aa34ec27731cd7a85cdb8e7c5b22b920cebee7bcc6fec0  agregation-enriched-2320-425.dump.
- 2027-01-02 12:12:39 UTC — publication validation exit 0. Reports retained in isolated scratch.
