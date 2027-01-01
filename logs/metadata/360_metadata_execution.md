# Checkpoint 360

- 2027-01-01 20:32:51 UTC — `python scripts/review/inspect_isbn_360.py` exit 0.

- 2027-01-01 20:34:36 UTC — `python scripts/review/isbn_queue_360.py ../catalogue359-reviewed.json` exit 0.

- 2027-01-01 20:34:49 UTC — final build/metadata/finalize commands: exit 0.
- 2027-01-01 20:34:54 UTC — `bash scripts/bash/restore_360_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg360-metadata-review-final` started, base 6dc6a7a8887408a65658205320feda6ed4a27101.
- 2027-01-01 20:35:12 UTC — validation exit 1. Reports retained in isolated scratch.

- 2027-01-01 20:35:35 UTC — First PG run exit 1 during edited-row refusal: fixed inherited test assigning 2005, equal to 3156 baseline. Generator now increments non-null year or sets missing to 2005; guaranteed edit. No test removed.
- 2027-01-01 20:35:35 UTC — `bash scripts/bash/restore_360_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg360-metadata-review-rerun` started, base 6dc6a7a8887408a65658205320feda6ed4a27101.
- Success: 1 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 20:35:55 UTC — validation exit 0. Reports retained in isolated scratch.
