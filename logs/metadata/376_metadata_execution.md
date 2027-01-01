# Checkpoint 376 execution journal

- Isolated clone from published 375. A6 3 positive, B6 zero. No remote writes.

- 2027-01-01 22:44:50 UTC — generation and independent ledger check exit 0.
- 2027-01-01 22:44:58 UTC — `bash scripts/bash/restore_376_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg376-metadata-review-final` started, base 1476c84259c5b3e69d1b150e9024a03bed6ffcd0.
- Success: 3 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 22:45:27 UTC — validation exit 0. Reports retained in isolated scratch.

- 2027-01-01 22:45:55 UTC — standalone PostgreSQL17.12 test exit0. Archive375 checksum OK, preview/apply/undo/replay, six expected rejection cases, 21 protected and 23 reverse fingerprints, three exact ISBN rows; graph107/267 no cycles. Full PG transcript in 376_pg17_output.txt. Previous ledger untouched.
