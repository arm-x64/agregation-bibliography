# Statut du dédoublonnage — 20 décembre 2026

> **Actualisation après Perrin, work à 0fc54e4.** Les scripts 71 à 100 ont retiré 30 fiches sur la copie PostgreSQL 17, soit **2 412 fiches**. Les 25 fiches conservées réunissent 88 liens et 46 exemplaires. Catalogue entier inchangé pour les 3 082 imports, 3 211 liens, 564 lignes d’inventaire (1 236 exemplaires quantifiés et une quantité inconnue) et zéro dépendance. Le contrôle final confirme aussi la fiche 1045 de Dumas, son crédit, son lien, sa citation brute et son exemplaire.
>
> [150 paires encore ouvertes, 109 groupes et 241 fiches](holds-after-perrin.md). Aucune paire à ISBN équivalents. Voir les [rapports individuels](../../logs/) et le [journal des exécutions](../../logs/execution_log.md). Pour reproduire cette étape, reprendre après Dubuc sur la copie de test et exécuter les cas 71 à 100 dans l’ordre numérique avec le mode verify de scripts/bash/review_print_cases.sh, puis final100 et les audits ci-dessous.

## Point de départ historique après Dubuc

Périmètre : catalogue de test PostgreSQL 17 après la fusion Dubuc (`2283873` sur `work`).

| Mesure | Résultat |
| --- | ---: |
| Fiches dans le catalogue de test | 2 442 |
| Fiches en moins depuis le point de départ (2 496) | 54 |
| Paires candidates | 181 |
| Groupes de fiches reliées par au moins une paire candidate | 134 |
| Fiches distinctes dans ces groupes | 294 |
| Paires à ISBN équivalents | 0 |

## Ce que comptent les trois chiffres

- **181 paires candidates** : 181 rapprochements entre deux fiches, signalés par l’audit. A–B et B–A ne font qu’une paire. Une même fiche peut apparaître dans plusieurs paires.
- **134 groupes** : 134 ensembles obtenus en réunissant les paires qui partagent une fiche, même indirectement. Si l’audit signale A–B et B–C, A, B et C forment un seul groupe, même si A–C n’est pas signalée.
- **294 fiches distinctes** : 294 identifiants de fiches différents apparaissent dans ces 181 paires. Chaque fiche est comptée une seule fois, même si elle apparaît dans plusieurs paires. Cela ne veut pas dire 294 ouvrages différents ni 294 doublons.

**Exemple dans l’audit :** pour *Géométrie*, tome 2, de Marcel Berger, l’audit signale les paires 509–1129, 509–2584 et 1129–2584. Cela donne **3 paires, 1 groupe et 3 fiches distinctes**, sans prouver que les trois fiches décrivent la même édition.

Les 181 paires ne sont pas 181 fusions à faire : un groupe peut contenir plusieurs éditions, tomes ou formats. Aucune fusion n’a été exécutée pour ce bilan. Prochaine vérification : *Histoire de l’analyse* de Pierre Dugac, en préservant les liens et l’exemplaire de l’ouvrage de Dumas.

## Reproduction
Sur le cluster PostgreSQL 17 de test, définir `PG17_BIN` et `REHEARSAL_CLUSTER` d'après l'environnement local.

```bash
bash scripts/bash/audit_remaining_duplicates.sh "$PG17_BIN" "$REHEARSAL_CLUSTER" inventory > /tmp/remaining-dedup-current.txt
bash scripts/bash/audit_remaining_duplicates.sh "$PG17_BIN" "$REHEARSAL_CLUSTER" inspect > /tmp/remaining-dedup-isbn.txt
python3 scripts/python/summarize_duplicate_inventory.py /tmp/remaining-dedup-current.txt /tmp/remaining-dedup-isbn.txt
```

Résultat vérifié : `candidate_pairs=181 candidate_groups=134 distinct_records=294 equivalent_isbn_pairs=0`.
