# Checkpoint 342 ISBN review

- 2027-01-01 17:36:56 UTC — local detached clone at 192460ef; verified catalogue 341 public projection SHA 53741ce73b56b42cfcddc2bf9b899f44a7557fc58a86072a237ea266a8c666cd.
- 2027-01-01 17:36:56 UTC — `python scripts/review/metadata_342.py ../catalogue341-metadata.json data/review/editions-342.csv` completed.
- 2027-01-01 17:37:14 UTC — final generator includes eight independently verified CY ebook identifiers.
- 2027-01-01 17:37:50 UTC — final generator added historical 2017/2019 jury proof 848 and historical ISBN 610/2565; same 24 changes.
- 2027-01-01 17:37:51 UTC — `bash scripts/bash/restore_342_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg342-metadata-review` started, base 192460ef974f4aaf6729de29d15b83346d2e48a5.
- Success: 24 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 17:38:11 UTC — validation exit 0. Reports retained in isolated scratch.
- 2027-01-01 17:38:41 UTC — `python scripts/review/isbn_queue_342.py ../catalogue341-metadata.json data/review/isbn-queue-342.csv` completed. Queue exact baseline partition, prior pointers are flags not verified conclusions.
- Final CY coherence review: 1719 held because ISBN implies De Boeck, normalized imprint Vuibert; 1701 exact PDF eISBN replaces it following ScholarVox same-docid proof. Canonical SHA-256 29ac2ed1c12785820225ee974e9898b186c15c563cf0577bff447d07f38e2f52; 24 only ISBN. Queue regenerated.
- 2027-01-01 17:40:14 UTC — `bash scripts/bash/restore_342_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg342-metadata-review-final` started, base 192460ef974f4aaf6729de29d15b83346d2e48a5.
- Success: 24 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 17:40:36 UTC — validation exit 0. Reports retained in isolated scratch.
- Final rerun after replacing 1719 with 1701: PostgreSQL 17.12 archive 341 checksum verified; preview, 24 exact ISBN changes, 21 protected fingerprints, all non-ISBN fields unchanged, 5 expected rejection cases, full undo and byte-identical replay passed; process exit 0. Final test directory pg342-metadata-review-final.
