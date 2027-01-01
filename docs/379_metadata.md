# Checkpoint 379 — deux éditions FGN précisément citées

Base 378 publique SHA-256 `ac27db219bb37a71b3514078ccaf1ee931792a9805a85bf5528000de483074e3`. A9 criblage pair-à-pair des collisions/variantes et nouvelle vérification de bibliographie originale, deux ajouts; B9 audit indépendant des identifiants de notices, zéro ajout. Voir `docs/379_collision_authority_audit.md` et rapport B9 indépendant.

| Notice | ISBN13 | Discriminant |
|---:|---|---|
| 2199 | 9782842251673 | Source FGN13b p526, Cassini Analyse II 2013, Sudoc174988559/BnF cb44282698q 3e unique, distinct 2009 |
| 2203 | 9782842251420 | Source FGN09 p526, Cassini Algèbre II 2009, Sudoc139939024/BnF cb43709004n 2e unique, distinct 2006 |

Preuves complètes dans `data/review/editions-379.csv`, origine explicite titre/auteurs/année, ISBN propre à l'unique manifestation publiée de cette année documentée (aucune prétention de reliure de copie individuelle). Les autres métadonnées, crédits, sources, stocks et dépendances restent inchangés. Aucun ISBN transféré depuis une autre notice; ISBN10/13 équivalents bloqués globalement.

Avant 785 ISBN renseignés et 1535 NULL. Après 787 et 1533. 2320 notices, 3221 sources, 64 sujets NULL, 1328 années NULL, 1960 éditions NULL, 107 dépendances / 267 couples accessibles / aucun cycle. Registre : deux modifications ciblées HOLD_CONCRET → AJOUT_379, 1715 lignes inchangées.

## Reproduction

`python scripts/review/build_metadata_379.py`; `python scripts/review/metadata_379.py ../catalogue378-root.json data/review/editions-379.csv`; `python scripts/review/isbn_queue_379.py ../catalogue378-root.json`; `python scripts/review/check_isbn_379_queue.py`; `python scripts/review/build_metadata_379.py finalize`. SHA canonique (lignes triées, colonnes tabulées) : `f3966a1c9cd8361124024bafc7ab03cb7740ab369946b62ae51fbee7900066af`. Génération et contrôle du registre exit0. Éditeur exact protégé, nombre NULL attendu zéro, test négatif modifie volontairement Cassini en Dunod pour vérifier refus. Script PG17.12 autonome : prévisualisation, application, six refus, annulation et réapplication, 21 empreintes protégées et 23 empreintes au retour. Résultat final dans le journal d'exécution. Aucun push, export ni déploiement par cet agent.

- [B9 identifier audit](379_identifier_audit.md): zero additional safe ISBNs; independent national verification of A9 IDs 2199/2203 yielded exact unique PPNs and no colliding ISBN.
