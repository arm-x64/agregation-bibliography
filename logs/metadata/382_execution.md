# Checkpoint 382 publication
- 2027-01-02 00:32:44 UTC — python3 -B scripts/review/update_382_documentation.py: success.
- 2027-01-02 00:33:12 UTC — python3 -B scripts/review/check_isbn_382_queue.py: exact one targeted row; 1527 HOLD.
- 2027-01-02 00:33:12 UTC — `bash scripts/bash/restore_382_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test382-publish` started, base 06bd782608b5bdb1c9981f7390b04d707b5af75c.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 381, all 23 baseline fingerprints matched. SHA-256: 6437e18a817dcad181e12aeca36be4b5e901aeef00846103fc5e8a6cde923e31  agregation-enriched-2320-382.dump.
- 2027-01-02 00:33:31 UTC — publication validation exit 0. Reports retained in isolated scratch.
- 2027-01-02 00:33:48 UTC — public TSV formatting only: CRLF→LF and empty final duplicates field represented by dash; exact generated TSV retained in independent audit checkout. No data decision changes.
