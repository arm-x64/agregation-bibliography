# Checkpoint 372 : cinq ISBN exacts, deuxième passage transversal

Base : manifeste 371 `2d1e7d71a440b3b092828caec2d03d6120fae85a`, projection vérifiée SHA-256 `9ab528e1aaa66cc19c5425dc42c91fcb70e4e824e12c0d29558742f7d97fcc79`. Les nouvelles passes A2 (sources numériques exactes et reliquats d'archives) et B2 (autorités bibliographiques sur réserves ciblées) sont à nouveau positives, donc le critère de clôture par deux passages successifs sans apport n'est pas atteint.

| Notice | ISBN13 | Discriminant |
|---:|---|---|
| 971 | 9782100744763 | Casamayou-Boucau, Chauvin, Connan, jury numérique 2e, Sudoc PPN193845849 texte électronique 2016, Google Books exact; autre PPN erroné identifié, papier distinct |
| 1576 | 9782842251093 | Rouvière, Dadoun 3e explicite, Sudoc PPN133973255 Cassini 2009, Oran et auteur |
| 1708 | 9782340102743 | Franchini/Jacquens, CY ScholarVox même docID 88968318, 2e numérique 2025 exacte, Ellipses et Decitre PDF |
| 1891 | 9782842252090 | Lehman, source Thomine explicite Cassini (pas Belin), éditeur et Sudoc PPN19097270X relié |
| 3162 | 9782729602314 | Abelson/Sussman, original Scribd français 1989 InterÉditions, Sudoc PPN001404482 et BnF exacts ; autre ISBN correspond à un livre de photographie |

Preuves complètes dans `data/review/editions-372.csv`, rapport A2 `docs/372_digital_audit.md` (35 notices de priorité3 et les 15 identifiants résiduels du premier contrôle des archives), et journal d'exécution. Les résultats d'autorité de la passe B2 sont joints séparément. Les deux notices numériques utilisent des ISBN électroniques précisément attestés, jamais les numéros imprimés des ouvrages. Préservation intégrale des autres champs, y compris les autres crédits éventuellement mentionnés dans les sources, les années/éditions, l'éditeur et les références historiques. L'édition attestée ne détermine pas un tirage particulier. Pas d'ISBN ajouté à une autre notice concurrente, contrôle ISBN10/13 global.

Avant : 753 ISBN renseignés, 1 567 NULL. Après : 758 et 1 562 respectivement. 2 320 notices, 3 221 liens sources, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL et graphe 107 dépendances/267 couples/absence de cycle inchangés. Le registre conserve les motifs antérieurs : 5 seules modifications ciblées de HOLD_CONCRET à AJOUT_372, 1 712 lignes du registre inchangées. Les 33 autres notices de priorité3 restent HOLD.

## Reproduction

`python scripts/review/build_metadata_372.py`; `python scripts/review/metadata_372.py ../catalogue371-reviewed.json data/review/editions-372.csv`; `python scripts/review/isbn_queue_372.py ../catalogue371-reviewed.json`; `python scripts/review/check_isbn_372_queue.py`; `python scripts/review/build_metadata_372.py finalize`. SHA canonique (lignes triées, colonnes tabulées) : `7458f1072d3771e2be58fca84fd40e030d329a408b8e2cde170a95eef86696a6`. Toutes ces commandes ont été exécutées exit0. Le script de validation autonome restaure le dump 371 PostgreSQL17.12 propre, exécute prévisualisation, application, six refus attendus, annulation et réapplication, compare les 21 empreintes protégées et les 23 empreintes au retour. Voir le journal d'exécution associé pour le résultat final. Aucun export ni déploiement par cet agent ; publication effectuée séparément.
