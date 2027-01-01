# Checkpoint 378 — ISBN de Dualité en algèbre linéaire confirmé

Base 377 publique, projection SHA-256 `20debbe5da980dd43b411a0e98bc956c4fc10a8cfc126beaad35085f33329681`. A8 criblage des lacunes éditeur/autorité sur 1536 réserves, un ajout; B8 audit indépendant des précisions de source originales, aucun autre ajout. Voir `docs/378_publisher_authority_audit.md` et rapport B8 indépendant.

| Notice | ISBN13 | Discriminant |
|---:|---|---|
| 318 | 9781492940685 | Mercier, titre et auteur exacts de source originale; Sudoc PPN182859657 unique, CreateSpace 2013 broché 71p, témoins imprimés concordants et aucun autre format documenté |

Preuve complète dans `data/review/editions-378.csv`. Les autres métadonnées, crédits, sources, stocks et dépendances restent inchangés. Aucun ISBN transféré depuis une autre notice; ISBN10/13 équivalents bloqués globalement.

Avant 784 ISBN renseignés et 1536 NULL. Après 785 et 1535. 2320 notices, 3221 sources, 64 sujets NULL, 1328 années NULL, 1960 éditions NULL, 107 dépendances / 267 couples accessibles / aucun cycle. Registre : une modification ciblée HOLD_CONCRET → AJOUT_378, 1716 lignes inchangées.

## Reproduction

`python scripts/review/build_metadata_378.py`; `python scripts/review/metadata_378.py ../catalogue377-root.json data/review/editions-378.csv`; `python scripts/review/isbn_queue_378.py ../catalogue377-root.json`; `python scripts/review/check_isbn_378_queue.py`; `python scripts/review/build_metadata_378.py finalize`. SHA canonique (lignes triées, colonnes tabulées) : `e63ad0e43f2a2ccf75bc5dc8d74a8402b9fd5ea9782224bd694a60dc8086c85a`. Génération et contrôle du registre exit0. Identité éditeur NULL protégée via EXCEPT et nombre exact, test négatif modifie volontairement cet éditeur pour vérifier le refus. Script PG17.12 autonome : prévisualisation, application, six refus, annulation et réapplication, 21 empreintes protégées et 23 empreintes au retour. Résultat final dans le journal d'exécution. Aucun push, export ni déploiement par cet agent.

- [B8 source qualifier audit](378_source_discriminator_audit.md): zero additional safe ISBNs; independent confirmation of A8 ID 318.
