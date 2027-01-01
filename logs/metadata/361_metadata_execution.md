# Revue 361

- 2027-01-01T21:43:05+01:00, clone local, `python scripts/review/inspect_isbn_361.py > ../inspect361.txt`: exit 0.

- 2027-01-01T21:44:32+01:00, test isolé `python scripts/review/isbn_queue_361.py ../catalogue360-reviewed.json`: exit 0.

```text
New review: 55 Counter({'HOLD_CONCRET': 55})
All statuses: Counter({'HOLD_CONCRET': 1125, 'IDENTITE_A_PRECISER': 249, 'MENTION_HISTORIQUE_A_RELIRE': 219, 'AJOUT_342': 24, 'AJOUT_344': 16, 'AJOUT_345': 12, 'AJOUT_354': 8, 'AJOUT_343': 8, 'AJOUT_349': 7, 'AJOUT_350': 6, 'AJOUT_346': 6, 'AJOUT_353': 5, 'AJOUT_347': 5, 'AJOUT_348': 5, 'AJOUT_351': 4, 'AJOUT_358': 4, 'AJOUT_355': 3, 'AJOUT_356': 3, 'AJOUT_357': 3, 'AJOUT_359': 2, 'AJOUT_352': 2, 'AJOUT_360': 1})
Remaining priority by unresolved status: Counter({('2_PRINT_SANS_DATE', 'HOLD_CONCRET'): 410, ('5_IDENTITE', 'HOLD_CONCRET'): 322, ('5_IDENTITE', 'MENTION_HISTORIQUE_A_RELIRE'): 219, ('4_DATE', 'HOLD_CONCRET'): 217, ('5_IDENTITE', 'IDENTITE_A_PRECISER'): 176, ('1_PRINT_DATE', 'HOLD_CONCRET'): 139, ('4_DATE', 'IDENTITE_A_PRECISER'): 41, ('3_NUMERIQUE_LIEN', 'HOLD_CONCRET'): 37, ('2_PRINT_SANS_DATE', 'IDENTITE_A_PRECISER'): 32})

```

- Recherche web ciblée (éditeur Hermann/Numilog, École polytechnique, BnF/ENP, EDP, Elsevier, Cambridge) et sources historiques relues pour les 35 premières entrées ; décisions fournies par le second relecteur pour les 20 suivantes. Aucun ISBN retenu.
- Aucun SQL, export ni déploiement : lot uniquement documentaire. Base `dd7ca0ddf6e61e428dd7b87d934768db48b21455`.

- 2027-01-01 20:47:11 UTC — Independent regeneration and byte comparison of both CSV files passed on verified 360 data; review-only publication. No migration, dump or manifest changes.
