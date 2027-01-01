# Checkpoint 373 : quatre ISBN confirmés par nouveaux discriminants

Base : manifeste 372 `0ae66971cec14a80d9306b6e68a2a9f1cb0b79e1`, projection SHA-256 `101e2a3d5fc4b43c393fc2d479f23fddcf5d61dac19f475230c79811ba368d26`. La passe A3 réexamine des réserves historiques de support/édition à partir de liens d'origine et d'autorités, et la B3 est indépendante ; toutes deux produisent de nouveaux ISBN. Le critère de clôture par deux passages successifs sans apport n'est pas atteint.

| Notice | ISBN13 | Discriminant |
|---:|---|---|
| 1090 | 9782340097995 | Daniel Li, 5livres PDF p3 item4 2e 2024, HEAD lien court ISBN10 exact, Ellipses et Sudoc PPN282703055 imprimé distinct du numérique |
| 1619 | 9782356710291 | Maisonneuve, original Mai13 avant création ebook 2023 ; Sudoc PPN16780586X et Biskra imprimé 2013 |
| 1816 | 9782916352657 | Belghiti/Mansuy/Vie, Naereen lien Koha imprimé, Sudoc PPN198336268, APMEP et 1024 contemporains même ISBN |
| 2210 | 9782340014817 | Jolissaint, Le Barbenchon JOL16, Ellipses seul imprimé, Sudoc PPN198217757 et fonds institutionnels |

Preuves complètes dans `data/review/editions-373.csv`, rapport A3 `docs/373_dated_audit.md` (présélection 402 réserves datées, contrôle ciblé des témoins, redirection HEAD sans visite marchande et métadonnées Sudoc), et rapport B3 indépendant joint séparément. Tous les ISBN ajoutés sont des manifestations précisément attestées ; aucun nouveau crédit, année, éditeur, support, discipline, source ou stock n'est inventé/modifié. Les éditions/tirages liés mais non discriminés restent en réserve. Le contrôle ISBN10/13 couvre la totalité du catalogue.

Avant : 758 ISBN renseignés, 1 562 NULL. Après : 762 et 1 558. 2 320 notices, 3 221 liens sources, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL et graphe 107 dépendances/267 couples/absence de cycle inchangés. Le registre conserve les motifs antérieurs : quatre seules modifications ciblées de HOLD_CONCRET à AJOUT_373, 1 713 lignes inchangées.

## Reproduction

`python scripts/review/build_metadata_373.py`; `python scripts/review/metadata_373.py ../catalogue372-reviewed.json data/review/editions-373.csv`; `python scripts/review/isbn_queue_373.py ../catalogue372-reviewed.json`; `python scripts/review/check_isbn_373_queue.py`; `python scripts/review/build_metadata_373.py finalize`. SHA canonique (lignes triées, colonnes tabulées) : `b09052664be6dd875e2b5745a706724ed3d516d877a9b890f529f1d54f5fea1a`. Toutes ces commandes ont été exécutées exit0. Le script autonome restaure le dump 372 PostgreSQL17.12 propre, exécute prévisualisation, application, six refus attendus, annulation et réapplication, compare les 21 empreintes protégées et les 23 empreintes au retour. Voir le journal d'exécution associé pour le résultat final. Aucun export ni déploiement par cet agent ; publication effectuée séparément.
