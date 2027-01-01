# Checkpoint 359

- 2027-01-01 20:17:37 UTC — `python scripts/review/inspect_isbn_359.py` exit 0.

- 2027-01-01 20:18:55 UTC — `bash scripts/review/check_isbn_359_pdf.sh` exit 0. Archived PDF pp3–4 shows Broché Karmati/Polteau and Poche Rombaldi; Amazon annotation 2100804553 and 2807315623, equivalent print ISBNs. No external merchant requests.

- 2027-01-01 20:19:47 UTC — `python scripts/review/isbn_queue_359.py ../catalogue358-reviewed.json` exit 0.

- 2027-01-01 20:20:14 UTC — final queue/build/metadata/finalize commands: exit 0. 2205 retained HOLD when exact dated duplicate 1576 uncovered.
- 2027-01-01 20:20:23 UTC — `bash scripts/bash/restore_359_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg359-metadata-review-final` started, base 01eca2401c8f92c039427cfd12d645090d3e953d.
- Success: 2 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 20:20:43 UTC — validation exit 0. Reports retained in isolated scratch.
