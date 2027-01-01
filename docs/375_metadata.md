# Checkpoint 375 — sept ISBN établis, nouvelles autorités

Base 374 : projection publique SHA-256 `39b989c949bec1288951d1cfa0b39a88b2cf1af7ea8045c87cea6452d6ad0dfb`. A5 et B5, deux approches indépendantes, nouvelles preuves discriminantes. Voir `docs/375_candidate_audit.md` et `docs/375_direct_catalogue_audit.md` (rapport B5 indépendant).

| Notice | ISBN13 | Discriminant |
|---:|---|---|
| 133 | 9782287597015 | Quarteroni/Sacco/Saleri titre initial 2000 et 2001 même ISBN; révision 2007 autre titre et autre ISBN |
| 189 | 9782711720699 | BnF et Sudoc 128652705, seul imprimé Cerrito 2008 |
| 207 | 9782100065318 | BnF et Sudoc 069337438, auteur confirme monographie française unique |
| 212 | 9782711748082 | Sudoc 077619048, Rey seul auteur et Berstel préfacier, Vuibert2004 |
| 272 | 9782748354102 | BnF/Sudoc 146874943 et IRMA/Sétif, titre exact unique Mercier2010 |
| 2279 | 9782729849672 | BnF/Sudoc 045332037, solo Leichtnam Algèbre et géométrie, distinct coécrit antérieur |
| 2934 | 9782100513789 | BnF/Sudoc 118628658, exact Paugam Dunod2007 |

Preuves complètes dans `data/review/editions-375.csv`. Les autres métadonnées, crédits, sources, stocks et dépendances restent inchangés. Aucun ISBN transféré depuis une autre notice; ISBN10/13 équivalents bloqués globalement.

Avant 772 ISBN renseignés et 1 548 NULL. Après 779 et 1 541. 2 320 notices, 3 221 sources, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL, 107 dépendances / 267 couples accessibles / aucun cycle. Le registre conserve les motifs antérieurs : 7 modifications ciblées HOLD_CONCRET → AJOUT_375, 1 710 lignes inchangées.

## Reproduction

`python scripts/review/build_metadata_375.py`; `python scripts/review/metadata_375.py ../catalogue374-root.json data/review/editions-375.csv`; `python scripts/review/isbn_queue_375.py ../catalogue374-root.json`; `python scripts/review/check_isbn_375_queue.py`; `python scripts/review/build_metadata_375.py finalize`. SHA canonique (lignes triées, colonnes tabulées) : `57eb9a53582302eaa2a2dbb9d8a2066e98a62d0f86cb4d32f9a0618e40ed4822`. Génération et contrôle du registre exit0. Identité éditeur NULL protégée via EXCEPT et nombre exact, test négatif modifie volontairement cet éditeur pour vérifier le refus. Script PG17.12 autonome : prévisualisation, application, six refus, annulation et réapplication, 21 empreintes protégées et 23 empreintes au retour. Résultat final dans le journal d'exécution. Aucun push, export ni déploiement par cet agent.
