# Revue ISBN 368

Base réelle : archive checkpoint 366, restaurée et vérifiée ; base documentaire revue 367, commit `8b76c0ef7b63f2490dcb851f75046631f92dd593`. Projection 366 live SHA-256 `1a8596eb788ed4b8e7a41c4ff34a0a58b0c05984e745f8a58d7a8cecee7685c0`.

55 identités priorité5 de la file 367, triées par identifiant, ont été examinées : 3 ISBN retenus et 52 réserves individualisées. Les décisions figurent dans `data/review/editions-368.csv`, `data/review/isbn-review-368.csv`, `data/review/isbn-queue-368.csv`.

- 1377 Paul Halmos, *L'algèbre linéaire en problèmes*, ISBN 9782842250898. Exact titre français et auteur dans l'archive Animathor, une seule manifestation imprimée française Cassini attestée par l'éditeur, la bibliothèque Biskra et une recension APMEP contemporaine. Aucun autre ISBN de manifestation française imprimée ou numérique trouvé après recherche ciblée. Le titre anglais est distinct.
- 1565 Dick Grune et al., *Compilateurs*, ISBN 9782100058877. L'original Dadoun 2014 p.25 cite le titre français exact. BnF SRU identifie une notice imprimée unique Dunod 2002, corroborée par les catalogues Biskra et Sétif. Les autres éditions anglaises ne sont pas la traduction française ; aucun autre format ou ISBN français exact retrouvé.
- 1570 Éric Leichtnam, *Exercices corrigés de mathématiques posés à l'oral des concours de Polytechnique et des ENS : Analyse*, ISBN 9782729879815. L'original Dadoun cite Leichtnam seul ; BnF, Ellipses et les catalogues Chlef et Saïda attestent cet ouvrage imprimé sous ce crédit. L'ancienne série à deux auteurs Leichtnam/Schauer est distincte ; aucun autre ISBN solo exact vérifié.

Les trois ISBN sont valides et absents (équivalents ISBN10 compris). Aucune année, édition, crédit ou maison d'édition n'est ajoutée. Les trois éditeurs initialement NULL restent NULL, avec contrôle d'identité exact par EXCEPT et test de refus des modifications non autorisées.

Autres réserves : collections de volumes non précisés, multiples manifestations ou éditions, titres abrégés, ISBN déjà attribués, polycopiés académiques et références à des fichiers PDF sans ISBN numérique identifié. Les liens Animathor originaux sont archivés et ont été relus intégralement ; seuls liens vers des polycopiés et ancres de la page ont été trouvés, pas de lien d'achat individualisant les manifestations de ce lot.

Résultat : 742 ISBN présents, 1 578 absents ; 2 320 notices, 3 221 citations, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL. File : 1 494 réserves concrètes, 84 identités encore à examiner ; aucune ligne historique ou A_REVOIR. Le contrôle distinct de la file vérifie précisément 55 changements et 1 662 lignes inchangées.

## Reproduction et contrôle

- `python scripts/review/inspect_isbn_368.py`
- `python scripts/review/check_isbn_368_sources.py`
- `python scripts/review/isbn_queue_368.py ../catalogue366-root.json`
- `python scripts/review/check_isbn_368_queue.py`
- `python scripts/review/build_metadata_368.py`
- `python scripts/review/metadata_368.py ../catalogue366-root.json data/review/editions-368.csv`
- `python scripts/review/build_metadata_368.py finalize`
- `bash scripts/bash/restore_368_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg368-metadata-review-final`

CSV SHA-256 canonique `fd4906a53f27057796d4288afe2dc812c9ffb8e27c3a256cb4d184b14235e6ce`. PostgreSQL 17.12 restauré sur instance isolée : preview/application/annulation/rejeu, trois ISBN exacts, six refus attendus dont altération éditeur NULL et variante ISBN10, tous champs non concernés inchangés ; 21 empreintes protégées, 23 retrouvées après annulation, graphe 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle. Exit 0. Aucun export, push, déploiement ou contrôle live exécuté dans cette copie ; les validations de publication relèvent du responsable d'intégration.
