# Checkpoint 375 execution journal

- Isolated clone from published 374. A5/B5 new authorities, no remote writes.

- 2027-01-01 22:33:25 UTC — generation and independent ledger check exit 0.

- 2027-01-01 22:33:36 UTC — final evidence supplemented with BnF Leichtnam records after SRU finished; regeneration/check exit 0.
- 2027-01-01 22:33:46 UTC — `bash scripts/bash/restore_375_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg375-metadata-review-final` started, base 54a29a318977e70d02b759d6dff1777c1982992d.
- Success: 7 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 22:34:16 UTC — validation exit 0. Reports retained in isolated scratch.

- 2027-01-01 22:34:38 UTC — standalone PostgreSQL17.12 test exit0. Archive374 checksum OK, preview/apply/undo/replay, six expected rejection cases, 21 protected and 23 reverse fingerprints, seven exact ISBN rows; graph107/267 no cycles. Full PG transcript in 375_pg17_output.txt. Previous ledger untouched.
