2027-01-01T22:36:43+01:00 python scripts/review/inspect_isbn_369.py > /tmp/369-inspect.txt : exit=0, isolated clone e34a4aa.
2027-01-01T22:36:54+01:00 pdftotext -layout and pdfinfo -url data/original/pdf/github.com__Naereen__Bibliographie-agregation-maths-option-info__blob__main__references.pdf : SUCCESS archived bibliography
2027-01-01T22:38:02+01:00 python scripts/review/check_isbn_369_sru.py > /tmp/369-sru.txt exit=0, metadata only, no book downloads.
2027-01-01T22:38:51+01:00 python scripts/review/check_isbn_369_monicault.py > /tmp/369-monicault.txt exit=0, metadata only, unavailable endpoints noted.
2027-01-01T22:39:49+01:00 python scripts/review/isbn_queue_369.py ../catalogue368-reviewed.json exit=0 New review: 55 Counter({'HOLD_CONCRET': 53, 'AJOUT_369': 2})
All statuses: Counter({'HOLD_CONCRET': 1547, 'IDENTITE_A_PRECISER': 29, 'AJOUT_342': 24, 'AJOUT_344': 16, 'AJOUT_345': 12, 'AJOUT_354': 8, 'AJOUT_343': 8, 'AJOUT_349': 7, 'AJOUT_350': 6, 'AJOUT_346': 6, 'AJOUT_362': 5, 'AJOUT_353': 5, 'AJOUT_347': 5, 'AJOUT_348': 5, 'AJOUT_363': 4, 'AJOUT_351': 4, 'AJOUT_358': 4, 'AJOUT_368': 3, 'AJOUT_355': 3, 'AJOUT_356': 3, 'AJOUT_357': 3, 'AJOUT_366': 2, 'AJOUT_369': 2, 'AJOUT_359': 2, 'AJOUT_352': 2, 'AJOUT_365': 1, 'AJOUT_360': 1})
Remaining priority by unresolved status: Counter({('5_IDENTITE', 'HOLD_CONCRET'): 673, ('2_PRINT_SANS_DATE', 'HOLD_CONCRET'): 440, ('4_DATE', 'HOLD_CONCRET'): 258, ('1_PRINT_DATE', 'HOLD_CONCRET'): 139, ('3_NUMERIQUE_LIEN', 'HOLD_CONCRET'): 37, ('5_IDENTITE', 'IDENTITE_A_PRECISER'): 29})
2027-01-01T22:39:49+01:00 python scripts/review/build_metadata_369.py exit=0
2027-01-01T22:39:50+01:00 python scripts/review/metadata_369.py ../catalogue368-reviewed.json data/review/editions-369.csv exit=0 2 77053a6c1191450ba46a69f8d2ff2d38d79963326cb144882af5a65a2e513daa
ISBN: 2 year: 0 edition: 0
2027-01-01T22:39:50+01:00 python scripts/review/build_metadata_369.py finalize exit=0 2 77053a6c1191450ba46a69f8d2ff2d38d79963326cb144882af5a65a2e513daa
2027-01-01T22:39:59+01:00 python scripts/review/check_isbn_369_queue.py exit=0 369 queue: exactly 55 changed identities, 1662 unchanged rows; 2 additions, 53 holds.
- 2027-01-01 21:39:59 UTC — `bash scripts/bash/restore_369_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg369-metadata-review-final` started, base e34a4aa52e68e4a8cedb93eb871cb211a90ed6fa.
- 2027-01-01 21:40:05 UTC — validation exit 1. Reports retained in isolated scratch.
2027-01-01T22:40:44+01:00 Test failed solely because generator replaced generic psql expected nonzero status 3 with row count 2; identity.err contains exact intended rejection; restore expected psql failure exit 3, no change to migration or assertions.
2027-01-01T22:40:44+01:00 python scripts/review/build_metadata_369.py finalize after correcting psql expected exit status exit=0
- 2027-01-01 21:40:44 UTC — `bash scripts/bash/restore_369_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg369-metadata-review-final2` started, base e34a4aa52e68e4a8cedb93eb871cb211a90ed6fa.
- Success: 2 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 21:41:07 UTC — validation exit 0. Reports retained in isolated scratch.
