# Checkpoint 347 — ISBN du fonds ancien du jury

## Périmètre

Revue de 49 notices de priorité 2 et statut A_REVOIR à partir du
catalogue public 346 (SHA-256 de projection
`441d540ca8cff716518ccd77f231309eb7badd7dde0a98d670f4678e62de46a3`).
Les 34 dernières lignes Rennes D et les 15 premières lignes Rennes H
(2725–2746) ont été contrôlées. L'archive est le catalogue du rapport du
jury session 2007, indépendamment de la date de capture Wayback.
Les sources, titres, éditeurs, dates et éditions ne changent pas.

| Notice | ISBN papier |
|---:|---|
|2679|9782916352008|
|2697|9782705614478|
|2698|9782705614485|
|2732|9782842250126|
|2735|9783540591108|

Faraut 2679 est l'édition Calvage & Mounet de 2006 : la recension
contemporaine SMF et l'inventaire commun exact de 2020 corroborent
l'ISBN. La date de source 2007 exclut la nouvelle édition ultérieure,
sans modifier 67, 646 et 1212. Fresnel Anneaux/Groupes, Hermann 2001,
sont des ISBN papier (Anneaux PDF distinct) ; Halmos 2000 et Hammer
et al. 1995 ont des preuves concordantes. Pour Hammer l'ISBN européen
est distingué par le site de l'auteur et le rapport 2020 de l'ISBN US ;
la réimpression 2011 est postérieure à la source. Aucun tirage matériel
individuel n'est inféré.

44 réserves concrètes, notamment Feller et Henrici (diverses éditions
et reliures), Franchini/Jacquens (programmes différents), Flory/Gostiaux
(identifiants déjà attribués), groupe Habsieger (numérotation insuffisante),
et fascicules sans ISBN prouvé. Les motifs et sources sont conservés dans
[`editions-347.csv`](../data/review/editions-347.csv) et
[`isbn-review-347.csv`](../data/review/isbn-review-347.csv).
Le [registre](../data/review/isbn-queue-347.csv) maintient les 1717
identifiants d'origine : 71 ajouts, 414 HOLD, 588 mentions historiques
à relire, 249 identités à préciser, 395 A_REVOIR (86 priorité2,
50 priorité4, 259 priorité5). Une mention historique n'est pas
un verdict définitif.

## Validation

2320 ouvrages, 674 ISBN renseignés contre 669, 1646 NULL contre 1651.
3221 citations, 64 sujets NULL, 1328 années NULL, 1960 éditions NULL,
107 dépendances et 267 couples accessibles attendus identiques.
SHA-256 canonique du lot
`83ae2e13166a1cb6fa62a2b3a542d639308850c6a6d280486080d3a4373b7084`.
Les tests PostgreSQL 17 restaurent le dump 346 contrôlé. Ils vérifient
la prévisualisation, application, annulation et réapplication, les refus
explicites et les empreintes protégées. Résultats effectivement exécutés
dans le [journal](../logs/metadata/347_metadata_execution.md).
Export et déploiement relèvent du coordinateur.
