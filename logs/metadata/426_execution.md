2027-01-02T12:20:12Z python3 -B scripts/review/screen_426_known_isbn.py exit 0; 137 candidates remaining after exclusions
2027-01-02T12:20:54Z python3 -B scripts/review/check_426_known_isbn.py exit 0; 35 exact ISBN national queries.
2027-01-02T12:21:29Z — focused web searches 2217 and 2719 identified exact first editions from author/academic references plus national and publisher successor evidence; two edition decisions routed to combined frozen lot. Other targeted 2412/2815 no ordinal. Documented docs/426_known_isbn_edition_review.md.
2027-01-02T12:21:44Z python3 -B scripts/review/check_date_edition_426_queue_root.py ../catalogue425-root.json exit 0
2027-01-02T12:21:44Z python3 -B scripts/review/update_426_documentation.py exit 0
- 2027-01-02 12:22:04 UTC — `bash scripts/bash/restore_426_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /tmp/test426-root` started, base 5cb04a1fac8d6c67c8381576166e1b54d7c5ce27.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 425, all 23 baseline fingerprints matched. SHA-256: c04d6169f6870eaaf442cf924df4560f1c8e5f9c522d9345f244948abd350ad1  agregation-enriched-2320-426.dump.
- 2027-01-02 12:22:18 UTC — publication validation exit 0. Reports retained in isolated scratch.
