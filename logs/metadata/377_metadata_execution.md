# Checkpoint 377 execution journal

- Isolated clone from published 376. A7 zero, B7 two positives. No remote writes.

- 2027-01-01 23:03:33 UTC — generation and independent ledger check exit 1.

- 2027-01-01 23:03:40 UTC — fixed generated queue assertion version 276 to actual 376 (sed prefix ambiguity); regenerate/check/finalize exit 0. Prior catalogue and ledger unchanged.
- 2027-01-01 23:03:48 UTC — `bash scripts/bash/restore_377_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg377-metadata-review-final` started, base 5465c38d3f70217b013b1ab6e96629dbee16ac44.
- Success: 2 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 23:04:12 UTC — validation exit 0. Reports retained in isolated scratch.

- 2027-01-01 23:04:39 UTC — standalone PostgreSQL17.12 test exit0. Archive376 checksum OK, preview/apply/undo/replay, six expected rejection cases, 21 protected and 23 reverse fingerprints, two exact ISBN rows; graph107/267 no cycles. Full PG transcript in 377_pg17_output.txt. Previous ledger untouched.
