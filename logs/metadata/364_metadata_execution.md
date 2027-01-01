# Revue 364

- 2027-01-01T22:02:57+01:00, clone local, `python scripts/review/inspect_isbn_364.py > ../inspect364.txt`: exit 0.

- 2027-01-01T22:03:17+01:00, `bash scripts/review/check_isbn_364_pdf.sh > ../inspect364-pdf.txt`: exit 0.

- 2027-01-01T22:04:37+01:00, test isolé `python scripts/review/isbn_queue_364.py ../catalogue363-reviewed.json`: exit 0.

```text
New review: 55 Counter({'HOLD_CONCRET': 55})
All statuses: Counter({'HOLD_CONCRET': 1281, 'IDENTITE_A_PRECISER': 249, 'MENTION_HISTORIQUE_A_RELIRE': 54, 'AJOUT_342': 24, 'AJOUT_344': 16, 'AJOUT_345': 12, 'AJOUT_354': 8, 'AJOUT_343': 8, 'AJOUT_349': 7, 'AJOUT_350': 6, 'AJOUT_346': 6, 'AJOUT_362': 5, 'AJOUT_353': 5, 'AJOUT_347': 5, 'AJOUT_348': 5, 'AJOUT_363': 4, 'AJOUT_351': 4, 'AJOUT_358': 4, 'AJOUT_355': 3, 'AJOUT_356': 3, 'AJOUT_357': 3, 'AJOUT_359': 2, 'AJOUT_352': 2, 'AJOUT_360': 1})
Remaining priority by unresolved status: Counter({('5_IDENTITE', 'HOLD_CONCRET'): 478, ('2_PRINT_SANS_DATE', 'HOLD_CONCRET'): 410, ('4_DATE', 'HOLD_CONCRET'): 217, ('5_IDENTITE', 'IDENTITE_A_PRECISER'): 176, ('1_PRINT_DATE', 'HOLD_CONCRET'): 139, ('5_IDENTITE', 'MENTION_HISTORIQUE_A_RELIRE'): 54, ('4_DATE', 'IDENTITE_A_PRECISER'): 41, ('3_NUMERIQUE_LIEN', 'HOLD_CONCRET'): 37, ('2_PRINT_SANS_DATE', 'IDENTITE_A_PRECISER'): 32})

```

- 2027-01-01T22:04:44+01:00, `python scripts/review/isbn_queue_364.py ../catalogue363-reviewed.json` after precise Patrois source path: exit 0.

```text
New review: 55 Counter({'HOLD_CONCRET': 55})
All statuses: Counter({'HOLD_CONCRET': 1281, 'IDENTITE_A_PRECISER': 249, 'MENTION_HISTORIQUE_A_RELIRE': 54, 'AJOUT_342': 24, 'AJOUT_344': 16, 'AJOUT_345': 12, 'AJOUT_354': 8, 'AJOUT_343': 8, 'AJOUT_349': 7, 'AJOUT_350': 6, 'AJOUT_346': 6, 'AJOUT_362': 5, 'AJOUT_353': 5, 'AJOUT_347': 5, 'AJOUT_348': 5, 'AJOUT_363': 4, 'AJOUT_351': 4, 'AJOUT_358': 4, 'AJOUT_355': 3, 'AJOUT_356': 3, 'AJOUT_357': 3, 'AJOUT_359': 2, 'AJOUT_352': 2, 'AJOUT_360': 1})
Remaining priority by unresolved status: Counter({('5_IDENTITE', 'HOLD_CONCRET'): 478, ('2_PRINT_SANS_DATE', 'HOLD_CONCRET'): 410, ('4_DATE', 'HOLD_CONCRET'): 217, ('5_IDENTITE', 'IDENTITE_A_PRECISER'): 176, ('1_PRINT_DATE', 'HOLD_CONCRET'): 139, ('5_IDENTITE', 'MENTION_HISTORIQUE_A_RELIRE'): 54, ('4_DATE', 'IDENTITE_A_PRECISER'): 41, ('3_NUMERIQUE_LIEN', 'HOLD_CONCRET'): 37, ('2_PRINT_SANS_DATE', 'IDENTITE_A_PRECISER'): 32})

```

- Recherche web et sources archivées relues ; décisions 35 + 20, aucune manifestation ISBN supplémentaire. Une commande sed exploratoire sur un nom inexistant, stderr masquée, n’a produit aucune modification ; le générateur réel a été exécuté et validé deux fois. Aucun SQL, export, déploiement.

- 2027-01-01 21:07:37 UTC — Independent regeneration and byte comparison of both CSV files passed on verified 363 data; review-only publication. No migration, dump or manifest changes.
