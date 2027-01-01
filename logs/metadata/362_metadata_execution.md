# Revue 362

- 2027-01-01T21:48:27+01:00, clone local, `python scripts/review/inspect_isbn_362.py > ../inspect362.txt`: exit 0.

- 2027-01-01T21:51:24+01:00, isolated clone `python scripts/review/isbn_queue_362.py ../catalogue360-root.json`: exit 0.

```text
New review: 55 Counter({'HOLD_CONCRET': 50, 'AJOUT_362': 5})
All statuses: Counter({'HOLD_CONCRET': 1175, 'IDENTITE_A_PRECISER': 249, 'MENTION_HISTORIQUE_A_RELIRE': 164, 'AJOUT_342': 24, 'AJOUT_344': 16, 'AJOUT_345': 12, 'AJOUT_354': 8, 'AJOUT_343': 8, 'AJOUT_349': 7, 'AJOUT_350': 6, 'AJOUT_346': 6, 'AJOUT_362': 5, 'AJOUT_353': 5, 'AJOUT_347': 5, 'AJOUT_348': 5, 'AJOUT_351': 4, 'AJOUT_358': 4, 'AJOUT_355': 3, 'AJOUT_356': 3, 'AJOUT_357': 3, 'AJOUT_359': 2, 'AJOUT_352': 2, 'AJOUT_360': 1})
Remaining priority by unresolved status: Counter({('2_PRINT_SANS_DATE', 'HOLD_CONCRET'): 410, ('5_IDENTITE', 'HOLD_CONCRET'): 372, ('4_DATE', 'HOLD_CONCRET'): 217, ('5_IDENTITE', 'IDENTITE_A_PRECISER'): 176, ('5_IDENTITE', 'MENTION_HISTORIQUE_A_RELIRE'): 164, ('1_PRINT_DATE', 'HOLD_CONCRET'): 139, ('4_DATE', 'IDENTITE_A_PRECISER'): 41, ('3_NUMERIQUE_LIEN', 'HOLD_CONCRET'): 37, ('2_PRINT_SANS_DATE', 'IDENTITE_A_PRECISER'): 32})

```

- 2027-01-01T21:51:24+01:00, isolated clone `python scripts/review/build_metadata_362.py`: exit 0.

```text

```

- 2027-01-01T21:51:24+01:00, isolated clone `python scripts/review/metadata_362.py ../catalogue360-root.json data/review/editions-362.csv`: exit 0.

```text
5 4cd6f98b4d0d2c1f5c87c521913d64f7170b107acda18abee7c6794975ebe299
ISBN: 5 year: 0 edition: 0

```

- 2027-01-01T21:51:25+01:00, isolated clone `python scripts/review/build_metadata_362.py finalize`: exit 0.

```text
5 4cd6f98b4d0d2c1f5c87c521913d64f7170b107acda18abee7c6794975ebe299

```
- 2027-01-01 20:51:29 UTC — `bash scripts/bash/restore_362_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg362-metadata-review-final` started, base 5ff994571edcb30c8983a683e5b6c154862b02c7.
- Success: 5 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 20:51:49 UTC — validation exit 0. Reports retained in isolated scratch.

- Sources web relues (éditeur, bibliothèques et citations archivées) ; 35 décisions premier relecteur, 20 second, dont 5 identifiants et 50 HOLD. Aucun changement de métadonnée autre qu’ISBN.
