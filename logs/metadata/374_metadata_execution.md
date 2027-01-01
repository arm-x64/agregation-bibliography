# Checkpoint 374 execution journal

- 2027-01-01 22:18:56 UTC — local clone manifest 373 40a26bdc0e9c973e158cc1d3bc91110732ce2403. A4 3 confirmations, B4 7. See independent audit execution journal. No remote writes.

- 2027-01-01 22:18:57 UTC — generation and independent ledger check exit 0.
- 2027-01-01 22:19:36 UTC — `bash scripts/bash/restore_374_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg374-metadata-review-final` started, base 40a26bdc0e9c973e158cc1d3bc91110732ce2403.
- Success: 10 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 22:19:59 UTC — validation exit 0. Reports retained in isolated scratch.

- 2027-01-01 22:20:18 UTC — standalone PostgreSQL17.12 test exit 0. Archive 373 checksum OK; preview/apply/undo/replay, six expected rejection cases, 21 protected and 23 reverse fingerprints, exact ten ISBN rows; graph 107 edges,267 reachable pairs, zero cycles. Prior ledger 373 git diff exit 0. Full local transcript: pg374-metadata-review-final.log.
