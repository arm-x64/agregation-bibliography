# Checkpoint 357

- 2027-01-01 20:03:32 UTC — `python scripts/review/inspect_isbn_357.py` exit 0.

- 2027-01-01 20:05:00 UTC — `python scripts/review/isbn_queue_357.py ../catalogue356-reviewed.json` exit 0.

- 2027-01-01 20:05:30 UTC — final queue/build/metadata/finalize commands: exit 0.
- 2027-01-01 20:05:36 UTC — `bash scripts/bash/restore_357_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg357-metadata-review-final` started, base 24fcde82373a19056bff929e7893192a3967f9c8.
- Success: 3 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 20:05:57 UTC — validation exit 0. Reports retained in isolated scratch.
