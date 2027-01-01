# Checkpoint 379 execution journal

- Isolated clone from published 378. A9 positive 2, B9 zero. No remote writes.

- 2027-01-01 23:34:17 UTC — generation and independent ledger check exit 0.
- 2027-01-01 23:34:25 UTC — `bash scripts/bash/restore_379_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg379-metadata-review-final` started, base e6448d1a8d76a87c4407d29280a77ee4a387635d.
- Success: 2 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 23:34:49 UTC — validation exit 0. Reports retained in isolated scratch.

- 2027-01-01 23:35:24 UTC — standalone PostgreSQL17.12 test exit0. Archive378 checksum OK, preview/apply/undo/replay, six expected rejection cases, 21 protected and 23 reverse fingerprints, two exact ISBN rows; graph107/267 no cycles. Full PG transcript in 379_pg17_output.txt. Previous ledger untouched.
