# Checkpoint 352 — revue ISBN

- Base e47de4d6532b512d529441d70b33c7d0bdbf1daf, source 6603e1beb448d17fbd6f0674df80cad4e4efc54d. Recherche préalable enregistrée dans isbn_decisions_352.py (35 + 15 notices). Projection dérivée exactement de 350 public vérifié et des 4 ajouts 351, SHA f84770e1cca50b832357ce0e786e220df50480a7da2b821400780cceeea486ad ; ni recherche ni test ne prétendent vérifier le déploiement 351.
- 2027-01-01 19:27:21 UTC — `python scripts/review/isbn_queue_352.py ../catalogue351-reviewed.json` exit 0.
- 2027-01-01 19:27:21 UTC — `python scripts/review/build_metadata_352.py` exit 0.
- 2027-01-01 19:27:22 UTC — `python scripts/review/metadata_352.py ../catalogue351-reviewed.json data/review/editions-352.csv` exit 0.
- 2027-01-01 19:27:22 UTC — `python scripts/review/build_metadata_352.py finalize` exit 0.
- 2027-01-01 19:27:28 UTC — `bash scripts/bash/restore_352_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg352-metadata-review-final` started, base e47de4d6532b512d529441d70b33c7d0bdbf1daf.
- Success: 2 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 19:27:54 UTC — validation exit 0. Reports retained in isolated scratch.
- 2027-01-01 19:28:15 UTC — PG17.12 exit 0. Archive 351 SHA OK; 2397|9782311002744|2011| et 2413|9782040016593|1967|; 267|6, 2320|107|50|2241|3092|0. Refus attendus présents, annulation et réapplication validées. File: 50 examinés, 48 HOLD, 2 AJOUT ; 698 renseignés/1622 NULL ; SHA canonique 6d194be7f5f5d39d7e97670bb532c93e506bed298920b239d34e8b32180eb883.
