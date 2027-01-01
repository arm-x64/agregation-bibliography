# Checkpoint 376 — trois ISBN confirmés

Base 375, projection publique SHA-256 `986111f4553f8150ad1903817054d28eacdd15b8966f0a4111c341e98af44f55`. A6/B6 réexaminent 932 réserves sans ISBN candidat explicite antérieur. A6 apporte trois confirmations, B6 aucune; la boucle de recherche n'est pas close. Voir `docs/376_fr_authority_audit.md` et `docs/376_foreign_authority_audit.md`.

| Notice | ISBN13 | Discriminant |
|---:|---|---|
| 263 | 9781523266319 | Mercier, deux notices Sudoc même imprimé, titre exact unique |
| 1438 | 9782916352053 | Audin, BnF/Sudoc unique ouvrage français; traduction anglaise séparée |
| 1870 | 9782746516663 | Tarissan, BnF/Sudoc et CNRS, source explicite Koha ancien |

Preuves complètes dans `data/review/editions-376.csv`. Les autres métadonnées, crédits, sources, stocks et dépendances restent inchangés. Aucun ISBN transféré depuis une autre notice; ISBN10/13 équivalents bloqués globalement.

Avant 779 ISBN renseignés et 1 541 NULL. Après 782 et 1 538. 2 320 notices, 3 221 sources, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL, 107 dépendances / 267 couples accessibles / aucun cycle. Registre : trois modifications ciblées HOLD_CONCRET → AJOUT_376, 1 714 lignes inchangées.

## Reproduction

`python scripts/review/build_metadata_376.py`; `python scripts/review/metadata_376.py ../catalogue375-root.json data/review/editions-376.csv`; `python scripts/review/isbn_queue_376.py ../catalogue375-root.json`; `python scripts/review/check_isbn_376_queue.py`; `python scripts/review/build_metadata_376.py finalize`. SHA canonique (lignes triées, colonnes tabulées) : `a41ba0852dc9056363f28ef4e8b0cc6e0646f38aa47501b7cd032d7470cba069`. Génération et contrôle du registre exit0. Identité éditeur NULL protégée via EXCEPT et nombre exact, test négatif modifie volontairement cet éditeur pour vérifier le refus. Script PG17.12 autonome : prévisualisation, application, six refus, annulation et réapplication, 21 empreintes protégées et 23 empreintes au retour. Résultat final dans le journal d'exécution. Aucun push, export ni déploiement par cet agent.
