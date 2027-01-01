# Checkpoint 377 — deux ISBN confirmés

Base 376 publique, projection SHA-256 `d249fbaf7d9fa227233e23d6764a9984743ba055b1928099b96034e8ddae6e24`. A7 recherche d'identifiants historiques non valides, zéro ajout ; B7 nouveaux témoins bibliographiques et fonds, deux ajouts. Voir `docs/377_malformed_authority_audit.md` et `docs/377_legacy_catalogue_audit.md` (rapport B7 indépendant).

| Notice | ISBN13 | Discriminant |
|---:|---|---|
| 1822 | 9782100511853 | Baynat, titre et 146 énoncés distinguent 2e2007/2009, Sudoc PPN117667250, différents 144/155 des autres éditions |
| 1872 | 9782212116359 | Schwarz, Eyrolles unique 2005, Sudoc PPN09021434X et présence fonds BRUZ-ENS Rennes, source Koha ancienne exacte |

Preuves complètes dans `data/review/editions-377.csv`. Les autres métadonnées, crédits, sources, stocks et dépendances restent inchangés. Aucun ISBN transféré depuis une autre notice; ISBN10/13 équivalents bloqués globalement.

Avant 782 ISBN renseignés et 1538 NULL. Après 784 et 1536. 2320 notices, 3221 sources, 64 sujets NULL, 1328 années NULL, 1960 éditions NULL, 107 dépendances / 267 couples accessibles / aucun cycle. Registre : deux modifications ciblées HOLD_CONCRET → AJOUT_377, 1715 lignes inchangées.

## Reproduction

`python scripts/review/build_metadata_377.py`; `python scripts/review/metadata_377.py ../catalogue376-root.json data/review/editions-377.csv`; `python scripts/review/isbn_queue_377.py ../catalogue376-root.json`; `python scripts/review/check_isbn_377_queue.py`; `python scripts/review/build_metadata_377.py finalize`. SHA canonique (lignes triées, colonnes tabulées) : `8828ab4200d02ca3d7317f8f653944d4ad2ec4db48bb949ca5e4b184a80c89e9`. Génération et contrôle du registre exit0 après correction de l'assertion de version documentée. Identité éditeur NULL protégée via EXCEPT et nombre exact, test négatif modifie volontairement cet éditeur pour vérifier le refus. Script PG17.12 autonome : prévisualisation, application, six refus, annulation et réapplication, 21 empreintes protégées et 23 empreintes au retour. Résultat final dans le journal d'exécution. Aucun push, export ni déploiement par cet agent.
