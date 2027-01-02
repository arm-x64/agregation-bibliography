2027-01-02T12:51:26Z python3 -B scripts/review/screen_429_known_isbn.py exit 0; 39 candidates
2027-01-02T12:52:20Z python3 -B scripts/review/check_429_known_isbn.py exit 0
2027-01-02T12:52:49Z reviewed 39 exact ISBN queries; 38 returned, 1051 HTTP404; supplemental web sources logged in docs/429_known_isbn_edition_review.md; 3 years+2 edition labels forwarded to combined migration.
2027-01-02T12:53:08Z queue check exit 0
2027-01-02T12:53:08Z documentation exit 0
- 2027-01-02 12:53:29 UTC — `bash scripts/bash/restore_429_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /tmp/test429-root` started, base 58eb882136e5abe688d888b773297866dad5700e.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 428, all 23 baseline fingerprints matched. SHA-256: fdef81a42186d0d1abe1233e2d6a716e575b0a537332218c4be2d7b7006f5d4f  agregation-enriched-2320-429.dump.
- 2027-01-02 12:53:46 UTC — publication validation exit 0. Reports retained in isolated scratch.
