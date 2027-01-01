# Checkpoint 340 metadata review

- 2027-01-01 16:56:32 UTC — local detached clone at e635fb4, review only.
- 2027-01-01 16:56:36 UTC — python scripts/review/340_original_citations.py ../catalogue339-root.json 1166 1176 1185 1204 1205 1238 1267 1268 1277 1314 2738 2817 2963 1438: success; verified raw Lyon (some undated) and Rennes source rows.
- 2027-01-01 16:56:50 UTC — python scripts/review/340_source_gap_audit.py ../catalogue339-root.json failed: AttributeError nullable CSV field; 1307 misaligned raw year Ellipses. Correcting null handling.
- 2027-01-01 16:56:50 UTC — python scripts/review/340_source_gap_audit.py ../catalogue339-root.json completed; no safe source gaps in this cohort.
- 2027-01-01 16:58:32 UTC — python scripts/review/metadata_340.py ../catalogue339-root.json data/review/editions-340.csv successful.
- 2027-01-01 16:59:08 UTC — final generator includes 670 after exact publisher edition check.
- 2027-01-01 16:59:19 UTC — `bash scripts/bash/restore_340_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg340-metadata-review` started, base e635fb47852576c182d9c9f4103057ed5d510990.
- Success: 4 ISBN additions and 9 edition labels; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 16:59:38 UTC — validation exit 0. Reports retained in isolated scratch.
- 2027-01-01 17:00:15 UTC — peer QA corrected four binding descriptions (438, 526, 585, 612 are softcover). Regenerated CSV with `python scripts/review/metadata_340.py ../catalogue339-root.json data/review/editions-340.csv`; canonical hash 26486afbd88653e4850d65f8d6d5a7a961f9d10063c46a14dfa02d44253f69d6; values and counts unchanged. Fresh rerun required.
- 2027-01-01 17:00:15 UTC — `bash scripts/bash/restore_340_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg340-metadata-review-corrected` started, base e635fb47852576c182d9c9f4103057ed5d510990.
- Success: 4 ISBN additions and 9 edition labels; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 17:00:38 UTC — validation exit 0. Reports retained in isolated scratch.
