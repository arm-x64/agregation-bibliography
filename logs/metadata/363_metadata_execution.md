# Revue 363

- 2027-01-01T21:54:59+01:00, clone local, `python scripts/review/inspect_isbn_363.py > ../inspect363.txt`: exit 0.

- 2027-01-01T21:57:16+01:00, clone local `python scripts/review/isbn_queue_363.py ../catalogue362-reviewed.json`: exit 0.

```text
New review: 55 Counter({'HOLD_CONCRET': 51, 'AJOUT_363': 4})
All statuses: Counter({'HOLD_CONCRET': 1226, 'IDENTITE_A_PRECISER': 249, 'MENTION_HISTORIQUE_A_RELIRE': 109, 'AJOUT_342': 24, 'AJOUT_344': 16, 'AJOUT_345': 12, 'AJOUT_354': 8, 'AJOUT_343': 8, 'AJOUT_349': 7, 'AJOUT_350': 6, 'AJOUT_346': 6, 'AJOUT_362': 5, 'AJOUT_353': 5, 'AJOUT_347': 5, 'AJOUT_348': 5, 'AJOUT_363': 4, 'AJOUT_351': 4, 'AJOUT_358': 4, 'AJOUT_355': 3, 'AJOUT_356': 3, 'AJOUT_357': 3, 'AJOUT_359': 2, 'AJOUT_352': 2, 'AJOUT_360': 1})
Remaining priority by unresolved status: Counter({('5_IDENTITE', 'HOLD_CONCRET'): 423, ('2_PRINT_SANS_DATE', 'HOLD_CONCRET'): 410, ('4_DATE', 'HOLD_CONCRET'): 217, ('5_IDENTITE', 'IDENTITE_A_PRECISER'): 176, ('1_PRINT_DATE', 'HOLD_CONCRET'): 139, ('5_IDENTITE', 'MENTION_HISTORIQUE_A_RELIRE'): 109, ('4_DATE', 'IDENTITE_A_PRECISER'): 41, ('3_NUMERIQUE_LIEN', 'HOLD_CONCRET'): 37, ('2_PRINT_SANS_DATE', 'IDENTITE_A_PRECISER'): 32})

```

- 2027-01-01T21:57:16+01:00, clone local `python scripts/review/build_metadata_363.py`: exit 0.

```text

```

- 2027-01-01T21:57:17+01:00, clone local `python scripts/review/metadata_363.py ../catalogue362-reviewed.json data/review/editions-363.csv`: exit 0.

```text
4 501f675d628bcf4f839fc693861656ee3744da71781abf748455280f1bd3ffef
ISBN: 4 year: 0 edition: 0

```

- 2027-01-01T21:57:17+01:00, clone local `python scripts/review/build_metadata_363.py finalize`: exit 0.

```text
4 501f675d628bcf4f839fc693861656ee3744da71781abf748455280f1bd3ffef

```
- 2027-01-01 20:57:25 UTC — `bash scripts/bash/restore_363_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg363-metadata-review-final` started, base 0b4253c4cf5101df3517f2417efa98def741fd15.
- Success: 4 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 20:57:48 UTC — validation exit 0. Reports retained in isolated scratch.

- Recherche web et sources historiques relues pour 35 décisions premier relecteur, 20 second ; quatre ISBN retenus dont une ligne éditeur NULL strictement préservée.
