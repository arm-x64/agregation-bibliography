# Revue 365

- 2027-01-01T22:08:51+01:00, clone local, `python scripts/review/inspect_isbn_365.py > ../inspect365.txt`: exit 0.

- 2027-01-01T22:11:31+01:00, clone local `python scripts/review/isbn_queue_365.py ../catalogue363-root.json`: exit 0.

```text
New review: 54 Counter({'HOLD_CONCRET': 53, 'AJOUT_365': 1})
All statuses: Counter({'HOLD_CONCRET': 1334, 'IDENTITE_A_PRECISER': 249, 'AJOUT_342': 24, 'AJOUT_344': 16, 'AJOUT_345': 12, 'AJOUT_354': 8, 'AJOUT_343': 8, 'AJOUT_349': 7, 'AJOUT_350': 6, 'AJOUT_346': 6, 'AJOUT_362': 5, 'AJOUT_353': 5, 'AJOUT_347': 5, 'AJOUT_348': 5, 'AJOUT_363': 4, 'AJOUT_351': 4, 'AJOUT_358': 4, 'AJOUT_355': 3, 'AJOUT_356': 3, 'AJOUT_357': 3, 'AJOUT_359': 2, 'AJOUT_352': 2, 'AJOUT_365': 1, 'AJOUT_360': 1})
Remaining priority by unresolved status: Counter({('5_IDENTITE', 'HOLD_CONCRET'): 531, ('2_PRINT_SANS_DATE', 'HOLD_CONCRET'): 410, ('4_DATE', 'HOLD_CONCRET'): 217, ('5_IDENTITE', 'IDENTITE_A_PRECISER'): 176, ('1_PRINT_DATE', 'HOLD_CONCRET'): 139, ('4_DATE', 'IDENTITE_A_PRECISER'): 41, ('3_NUMERIQUE_LIEN', 'HOLD_CONCRET'): 37, ('2_PRINT_SANS_DATE', 'IDENTITE_A_PRECISER'): 32})

```

- 2027-01-01T22:11:31+01:00, clone local `python scripts/review/build_metadata_365.py`: exit 0.

```text

```

- 2027-01-01T22:11:31+01:00, clone local `python scripts/review/metadata_365.py ../catalogue363-root.json data/review/editions-365.csv`: exit 0.

```text
1 f3159c6cd102955676272d710b3c5dafcedf58762d09d141cb433bbd2d7182bc
ISBN: 1 year: 0 edition: 0

```

- 2027-01-01T22:11:31+01:00, clone local `python scripts/review/build_metadata_365.py finalize`: exit 0.

```text
1 f3159c6cd102955676272d710b3c5dafcedf58762d09d141cb433bbd2d7182bc

```
- 2027-01-01 21:11:36 UTC — `bash scripts/bash/restore_365_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg365-metadata-review-final` started, base 664b6d87cfd25a4a48a45d284ebce9d5b433e543.
- Success: 1 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 21:12:00 UTC — validation exit 0. Reports retained in isolated scratch.

- Sources web et historiques relues pour les 34 premiers cas, 20 décisions second relecteur ; 1 ISBN, 53 réserves, fin de la cohorte historique. Aucun autre champ modifié.
