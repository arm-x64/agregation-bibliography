# Checkpoint 353

- 2027-01-01 19:33:05 UTC — `python scripts/review/inspect_isbn_353.py` exit 0.
- 2027-01-01 19:33:11 UTC — corrected CSV logical row index and reran `python scripts/review/inspect_isbn_353.py` exit 0.
- 2027-01-01 19:34:14 UTC — added exact HTML links and full author collision inspection, `python scripts/review/inspect_isbn_353.py` exit 1.
- 2027-01-01 19:34:20 UTC — HTML extraction first attempt failed missing bs4; switched to stdlib regex and reran `python scripts/review/inspect_isbn_353.py` exit 0.
- 2027-01-01 19:34:26 UTC — repaired escaped whitespace in HTML extraction and reran `python scripts/review/inspect_isbn_353.py` exit 0.
- 2027-01-01 19:36:28 UTC — `python scripts/review/isbn_queue_353.py ../catalogue352-reviewed.json` exit 0.
- 2027-01-01 19:36:29 UTC — `python scripts/review/build_metadata_353.py` exit 0.
- 2027-01-01 19:36:29 UTC — `python scripts/review/metadata_353.py ../catalogue352-reviewed.json data/review/editions-353.csv` exit 0.
- 2027-01-01 19:36:29 UTC — `python scripts/review/build_metadata_353.py finalize` exit 0.
- 2027-01-01 19:36:38 UTC — `bash scripts/bash/restore_353_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg353-metadata-review-final` started, base cc3bd8726972339782f3ff810ad623217b93cd16.
- Success: 5 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 19:36:59 UTC — validation exit 0. Reports retained in isolated scratch.
- 2027-01-01 19:37:23 UTC — PG17.12 exit 0. Archive 352 SHA OK; 268|9782916352336||, 327|9782340005242||, 349|9782916352756||, 369|9782842252922||, 394|9782916352848||; 267|6, 2320|107|50|2241|3092|0. Refus attendus présents, annulation et réapplication validées. File 55 examinés, 50 HOLD, 5 AJOUT ; 703 renseignés/1617 NULL ; SHA canonique 1245ba92e902bf63480ec33de87eae833ec48598b978974538da60a75cf82423. Base cc3bd8726972339782f3ff810ad623217b93cd16, source 9dc67d18e05d3d925de93f1889801fbe637fa632.
