# Checkpoint 348 — ISBN du fonds ancien du jury

## Périmètre

Revue de 55 notices de priorité 2 et statut A_REVOIR à partir du
catalogue public 347 (SHA-256 de projection
`21a8381603d450f3cbb5ab03765ea41ea427c6a820e57810de5a7b6aaf0d0d43`).
Les 40 dernières lignes Rennes H et les 15 premières lignes Rennes N
(2837–2858) ont été contrôlées. L'archive est le catalogue du rapport du
jury session 2007, indépendamment de la date de capture Wayback.
Aucune modification de source, titre, auteur, éditeur, date ou édition.

| Notice | ISBN papier |
|---:|---|
|2753|9780486633312|
|2794|9782711789610|
|2805|9782729801489|
|2815|9782729814182|
|2847|9783540673873|

Katznelson Dover 1976 est distinct de Wiley 1968 et Cambridge 2004,
attesté par deux bibliographies nationales/institutionnelles.
Lion, Géométrie du plan, est identifié par Publimath, le catalogue Bejaia
et le livre papier ; les dates divergentes ne sont pas modifiées.
Marcé/Deval-Guilly, problèmes ENSI, même ISBN chez l'éditeur et libraire,
avec les deux crédits et le contenu du volume 1976–1980 confirmés par
le catalogue Orléans. Mignotte, Algèbre concrète, confirmation par
deux universités pour le même ISBN papier. Petazzoni Springer 2001
concorde dans deux catalogues et l'inventaire 2020 de bibliothèque commune.

50 réserves concrètes, notamment les éditions multiples, identifiants
déjà attribués, citations agrégées ou ISBN mal transcrits. Knuth volume 2
dans l'inventaire 2020 porte un ISBN au checksum invalide ; il ne suffit
pas pour attribuer un identifiant à l'archive de 2007 (2756). Les motifs
exacts et sources sont conservés dans
[`editions-348.csv`](../data/review/editions-348.csv) et
[`isbn-review-348.csv`](../data/review/isbn-review-348.csv).
Le [registre](../data/review/isbn-queue-348.csv) maintient les 1717
identifiants d'origine : 76 ajouts, 464 HOLD, 588 mentions historiques
à relire, 249 identités à préciser, 340 A_REVOIR (31 priorité2,
50 priorité4, 259 priorité5). Une mention historique n'est pas
un verdict définitif.

## Validation

2320 ouvrages, 679 ISBN renseignés contre 674, 1641 NULL contre 1646.
3221 citations, 64 sujets NULL, 1328 années NULL, 1960 éditions NULL,
107 dépendances et 267 couples accessibles attendus identiques.
SHA-256 canonique du lot
`9e4292beb01764084a3ecfad2e07f54632ad3f17c6d753495d7ddad60144d4d9`.
Les tests PostgreSQL 17 restaurent le dump 347 contrôlé et vérifient
la prévisualisation, application, annulation et réapplication, les refus
explicites et les empreintes protégées. Résultats effectivement exécutés
dans le [journal](../logs/metadata/348_metadata_execution.md).
Export et déploiement relèvent du coordinateur.
