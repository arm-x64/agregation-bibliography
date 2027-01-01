# Checkpoint 349 — ISBN du fonds ancien et inventaire commun du jury

## Périmètre

Revue de 57 notices à partir du checkpoint 348 local vérifié (projection
dérivée des cinq changements exacts du 347, SHA-256
`003fb83120ca5a1b6f263a1c5c177595ef41ac05d96595bb7bf6a2911889811b`).
La mise en ligne du 348 n'était pas affirmée lors de cette génération.
31 dernières lignes Rennes N de priorité 2 A_REVOIR et 26 pointeurs
historiques de priorité 2 (les 25 premiers par ID plus 740) examinés.
Le fonds Rennes correspond au rapport du jury session 2007, indépendamment
de la date de capture Wayback.

| Notice | ISBN papier |
|---:|---|
|740|9780201896848|
|2870|9782225847561|
|2878|9783540659860|
|2886|9782100053315|
|2889|9782729895679|
|2890|9782729896591|
|2901|9782856290453|

Knuth volume II : le rapport de bibliothèque commune 2020 imprime un
ISBN-10 précédé de 978, invalide en ISBN-13. L'éditeur, l'auteur et la
bibliothèque UPC confirment l'identifiant papier exact de troisième
édition 1997 du volume, distinct du volume I et III assignés au 345.
L'inventaire 2026 contient un seul exemplaire ; les autres citations
2756/3155 demeurent distinctes. Aucun numéro d'édition ni date ajouté.
Ruaud/Warusfel, Algèbre 3 Masson 1995 : catalogue Guelma, libraire
et recension contemporaine concordent. Sauvageot Springer 2000 broché,
Sedgewick Dunod 2001 (ancienne manifestation InterÉditions distincte),
Servien tomes 3 et 4 chez Ellipses et Tenenbaum/Wu tome 2 SMF ont chacun
des preuves bibliographiques individualisées.

50 réserves concrètes, notamment les éditions concurrentes et identifiants
déjà présents. Les motifs et sources sont conservés dans
[`editions-349.csv`](../data/review/editions-349.csv) et
[`isbn-review-349.csv`](../data/review/isbn-review-349.csv).
Le [registre](../data/review/isbn-queue-349.csv) maintient les 1717
identifiants d'origine : 83 ajouts, 514 HOLD, 562 mentions historiques
à relire, 249 identités à préciser, 309 A_REVOIR (50 priorité4,
259 priorité5). Aucun A_REVOIR de priorité2 ne reste, mais 123 pointeurs
historiques et 32 identités à préciser de cette priorité demeurent.
Une mention historique n'est pas un verdict définitif.

## Validation

2320 ouvrages, 686 ISBN renseignés contre 679, 1634 NULL contre 1641.
3221 citations, 64 sujets NULL, 1328 années NULL, 1960 éditions NULL,
107 dépendances et 267 couples accessibles attendus identiques.
SHA-256 canonique du lot
`28fed6b4132f3ad9ab1e47aeefbaaed4df7ca5e19e98006795a2368ce00161f1`.
Les tests PostgreSQL 17 restaurent le dump 348 contrôlé et vérifient
la prévisualisation, application, annulation et réapplication, les refus
explicites et les empreintes protégées. Résultats effectivement exécutés
dans le [journal](../logs/metadata/349_metadata_execution.md).
Export et déploiement relèvent du coordinateur.
