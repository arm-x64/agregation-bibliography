2027-01-01T22:14:29+01:00 python scripts/review/inspect_isbn_366.py > /tmp/366-inspect.txt : SUCCESS, 35 identities; isolated clone 5de46c0.
2027-01-01T22:14:52+01:00 pdftotext -layout data/original/pdf/agregmaths.free.fr__doc__divers__malle-lyon.pdf /tmp/366-lyon.txt : SUCCESS, original physical list examined
2027-01-01T22:16:46+01:00 python scripts/review/isbn_queue_366.py ../catalogue365-reviewed.json exit=1
2027-01-01T22:16:46+01:00 python scripts/review/build_metadata_366.py exit=0
2027-01-01T22:16:47+01:00 python scripts/review/metadata_366.py ../catalogue365-reviewed.json data/review/editions-366.csv exit=1
2027-01-01T22:16:47+01:00 python scripts/review/build_metadata_366.py finalize exit=1
2027-01-01T22:16:59+01:00 Failure detail: initial decisions tuple 2144 omitted line 31 due sed; metadata generation and finalize consequently failed. Fixed tuple and last_review_checkpoint.
2027-01-01T22:16:59+01:00 python scripts/review/isbn_queue_366.py ../catalogue365-reviewed.json exit=0 New review: 55 Counter({'HOLD_CONCRET': 53, 'AJOUT_366': 2})
All statuses: Counter({'HOLD_CONCRET': 1387, 'IDENTITE_A_PRECISER': 194, 'AJOUT_342': 24, 'AJOUT_344': 16, 'AJOUT_345': 12, 'AJOUT_354': 8, 'AJOUT_343': 8, 'AJOUT_349': 7, 'AJOUT_350': 6, 'AJOUT_346': 6, 'AJOUT_362': 5, 'AJOUT_353': 5, 'AJOUT_347': 5, 'AJOUT_348': 5, 'AJOUT_363': 4, 'AJOUT_351': 4, 'AJOUT_358': 4, 'AJOUT_355': 3, 'AJOUT_356': 3, 'AJOUT_357': 3, 'AJOUT_366': 2, 'AJOUT_359': 2, 'AJOUT_352': 2, 'AJOUT_365': 1, 'AJOUT_360': 1})
Remaining priority by unresolved status: Counter({('5_IDENTITE', 'HOLD_CONCRET'): 531, ('2_PRINT_SANS_DATE', 'HOLD_CONCRET'): 440, ('4_DATE', 'HOLD_CONCRET'): 240, ('5_IDENTITE', 'IDENTITE_A_PRECISER'): 176, ('1_PRINT_DATE', 'HOLD_CONCRET'): 139, ('3_NUMERIQUE_LIEN', 'HOLD_CONCRET'): 37, ('4_DATE', 'IDENTITE_A_PRECISER'): 18})
2027-01-01T22:17:00+01:00 python scripts/review/metadata_366.py ../catalogue365-reviewed.json data/review/editions-366.csv exit=0 2 4af9510591a2a97220bcb8371365c7ce06f5709001929e369f3f46eec0fc1b8f
ISBN: 2 year: 0 edition: 0
2027-01-01T22:17:00+01:00 python scripts/review/build_metadata_366.py finalize exit=0 2 4af9510591a2a97220bcb8371365c7ce06f5709001929e369f3f46eec0fc1b8f
- 2027-01-01 21:17:04 UTC — `bash scripts/bash/restore_366_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg366-metadata-review-final` started, base 5de46c0588d555a5b077abde1158eb5ad24da710.
- Success: 2 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 21:17:29 UTC — validation exit 0. Reports retained in isolated scratch.
