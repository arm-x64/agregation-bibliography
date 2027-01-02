# Checkpoint 384 publication
- 2027-01-02 01:13:04 UTC — python3 -B scripts/review/update_384_documentation.py exit 0.
- 2027-01-02 01:13:09 UTC — python3 -B scripts/review/check_isbn_384_queue.py: exact one targeted row; 1525 HOLD.
- 2027-01-02 01:13:09 UTC — `bash scripts/bash/restore_384_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test384-publish` started, base ef8e3295a2a5c8428a6f95509f3c48b998e5afb1.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 383, all 23 baseline fingerprints matched. SHA-256: 8164e7bd6ecbfcb81f8134705edd6e43893bce36c9f9447d732a26ce92ca5d23  agregation-enriched-2320-384.dump.
- 2027-01-02 01:13:27 UTC — publication validation exit 0. Reports retained in isolated scratch.
- 2027-01-02 01:14:37 UTC — publication Markdown trailing whitespace normalized, no decision changes.
