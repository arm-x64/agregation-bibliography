# Checkpoint 354

- 2027-01-01 19:39:44 UTC — `python scripts/review/inspect_isbn_354.py` exit 0.
- 2027-01-01 19:42:36 UTC — `python scripts/review/isbn_queue_354.py ../catalogue353-reviewed.json` exit 0.
- 2027-01-01 19:42:36 UTC — `python scripts/review/build_metadata_354.py` exit 0.
- 2027-01-01 19:42:36 UTC — `python scripts/review/metadata_354.py ../catalogue353-reviewed.json data/review/editions-354.csv` exit 0.
- 2027-01-01 19:42:36 UTC — `python scripts/review/build_metadata_354.py finalize` exit 0.
- 2027-01-01 19:42:44 UTC — `bash scripts/bash/restore_354_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg354-metadata-review-final` started, base ced035f517dcb43e45c36e62941a77f44468aa67.
- Success: 8 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 19:43:16 UTC — validation exit 0. Reports retained in isolated scratch.
- 2027-01-01 19:43:47 UTC — PG17.12 exit 0. Archive 353 SHA OK; 444|9782340013049||, 1381|9782842252540||, 1407|9782311405279||, 1420|9782916352305||, 1426|9782729803162||, 1783|9782729801809||, 1826|9782340010055||, 1841|9782225810879||; graphe 267|6, 2320|107|50|2241|3092|0. Refus attendus présents, annulation/réapplication validées. File 55 examinés, 47 HOLD, 8 AJOUT, 711 renseignés/1609 NULL ; SHA canonique 9893a8a4e093d470ac4643b2bd9114e37ba0522891ab009e58674bc48bd23128. Base ced035f517dcb43e45c36e62941a77f44468aa67, source 3b65d565fc0dd192e6f5662a66c6064f63bff1cc.
