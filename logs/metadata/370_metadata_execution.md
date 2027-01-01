2027-01-01T22:44:38+01:00 python scripts/review/inspect_isbn_370.py > /tmp/370-inspect.txt : exit=0, isolated clone f110661.
2027-01-01T22:45:47+01:00 python scripts/review/isbn_queue_370.py ../catalogue369-reviewed.json exit=0 New review: 29 Counter({'HOLD_CONCRET': 28, 'AJOUT_370': 1})
All statuses: Counter({'HOLD_CONCRET': 1575, 'AJOUT_342': 24, 'AJOUT_344': 16, 'AJOUT_345': 12, 'AJOUT_354': 8, 'AJOUT_343': 8, 'AJOUT_349': 7, 'AJOUT_350': 6, 'AJOUT_346': 6, 'AJOUT_362': 5, 'AJOUT_353': 5, 'AJOUT_347': 5, 'AJOUT_348': 5, 'AJOUT_363': 4, 'AJOUT_351': 4, 'AJOUT_358': 4, 'AJOUT_368': 3, 'AJOUT_355': 3, 'AJOUT_356': 3, 'AJOUT_357': 3, 'AJOUT_366': 2, 'AJOUT_369': 2, 'AJOUT_359': 2, 'AJOUT_352': 2, 'AJOUT_365': 1, 'AJOUT_360': 1, 'AJOUT_370': 1})
Remaining priority by unresolved status: Counter({('5_IDENTITE', 'HOLD_CONCRET'): 701, ('2_PRINT_SANS_DATE', 'HOLD_CONCRET'): 440, ('4_DATE', 'HOLD_CONCRET'): 258, ('1_PRINT_DATE', 'HOLD_CONCRET'): 139, ('3_NUMERIQUE_LIEN', 'HOLD_CONCRET'): 37})
2027-01-01T22:45:47+01:00 python scripts/review/build_metadata_370.py exit=0
2027-01-01T22:45:47+01:00 python scripts/review/metadata_370.py ../catalogue369-reviewed.json data/review/editions-370.csv exit=0 1 e8810cc274027a447ed96b43f91074880d62f2bd38841f054d1e54f2b6b14a6f
ISBN: 1 year: 0 edition: 0
2027-01-01T22:45:47+01:00 python scripts/review/build_metadata_370.py finalize exit=0 1 e8810cc274027a447ed96b43f91074880d62f2bd38841f054d1e54f2b6b14a6f
2027-01-01T22:45:54+01:00 python scripts/review/check_isbn_370_queue.py exit=0 370 queue: exactly 29 changed identities, 1688 unchanged rows; 1 addition, 28 holds.
- 2027-01-01 21:45:54 UTC — `bash scripts/bash/restore_370_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg370-metadata-review-final` started, base f11066187c50f02655505790212bcf618f68a510.
- Success: 1 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 21:46:19 UTC — validation exit 0. Reports retained in isolated scratch.
