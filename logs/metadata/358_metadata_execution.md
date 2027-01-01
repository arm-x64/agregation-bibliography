# Checkpoint 358

- 2027-01-01 20:10:41 UTC — `python scripts/review/inspect_isbn_358.py` exit 0.

- 2027-01-01 20:10:50 UTC — `python scripts/review/inspect_isbn_358.py` pointer inspection exit 0.

- 2027-01-01 20:12:22 UTC — `bash scripts/review/check_isbn_358_redirects.sh` exit 0. Archived public links resolve to exact ISBN10 redirects: 2807360823, 2807361668, 280733220X (already 1686), 2100700936. No merchant page fetched.

- 2027-01-01 20:13:12 UTC — `python scripts/review/isbn_queue_358.py ../catalogue357-reviewed.json` exit 0.

- 2027-01-01 20:13:39 UTC — final queue/build/metadata/finalize commands: exit 0.
- 2027-01-01 20:13:48 UTC — `bash scripts/bash/restore_358_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg358-metadata-review-final` started, base 1f13d7da4436e4609342d14d05490633583b5a08.
- 2027-01-01 20:13:55 UTC — validation exit 1. Reports retained in isolated scratch.

- 2027-01-01 20:14:28 UTC — First PG run exit 1 during expected refusal: generator accidentally replaced psql exit status 3 with row count 4. Corrected generator to preserve status 3 and regenerate; no assertion removed.
- 2027-01-01 20:14:28 UTC — `bash scripts/bash/restore_358_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg358-metadata-review-rerun` started, base 1f13d7da4436e4609342d14d05490633583b5a08.
- Success: 4 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 20:14:49 UTC — validation exit 0. Reports retained in isolated scratch.
