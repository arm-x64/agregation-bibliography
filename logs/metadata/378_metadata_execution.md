# Checkpoint 378 execution journal

- Isolated clone from published 377. A8 positive 1, B8 zero. No remote writes.

- 2027-01-01 23:22:49 UTC — generation and independent ledger check exit 0.
- 2027-01-01 23:22:55 UTC — `bash scripts/bash/restore_378_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg378-metadata-review-final` started, base 960ff13f7aa34e086e7d5de791be006ff04a827b.
- Success: 1 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 23:23:19 UTC — validation exit 0. Reports retained in isolated scratch.

- 2027-01-01 23:23:30 UTC — standalone PostgreSQL17.12 test exit0. Archive377 checksum OK, preview/apply/undo/replay, six expected rejection cases, 21 protected and 23 reverse fingerprints, exact ISBN row; graph107/267 no cycles. Full PG transcript in 378_pg17_output.txt. Previous ledger untouched.
