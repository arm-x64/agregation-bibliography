2027-01-02T12:40:55Z python3 -B scripts/review/screen_428_known_isbn.py exit 0; 71 candidates remaining after exclusions
2027-01-02T12:41:41Z python3 -B scripts/review/check_428_known_isbn.py exit 0; 32 exact ISBN national queries.
2027-01-02T12:42:08Z — focused web searches 2631,2435/2436,2492; no additional ordinal. National 2425 field205, 2631/3035 field305 qualify; exact original CSV lines examined and documented in docs/428_known_isbn_edition_review.md. Routed three verified decisions to combined lot.
2027-01-02T12:42:27Z python3 -B scripts/review/check_date_edition_428_queue_root.py ../catalogue427-root.json exit 0
2027-01-02T12:42:27Z python3 -B scripts/review/update_428_documentation.py exit 0
- 2027-01-02 12:42:50 UTC — `bash scripts/bash/restore_428_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /tmp/test428-root` started, base 2326a0faf54962af7637aaf589560d3956cd51f7.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 427, all 23 baseline fingerprints matched. SHA-256: 204bc92fafa885bc3a01f24c64621e93883568830975114af802644fce911066  agregation-enriched-2320-428.dump.
- 2027-01-02 12:43:10 UTC — publication validation exit 0. Reports retained in isolated scratch.
