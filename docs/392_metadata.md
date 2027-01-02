# 392 — fin du premier balayage national des ISBN connus

Base checkpoint 391 vérifié : 795 ISBN, 1 127 années, 434 mentions d’édition, 2 320 notices, 3 221 citations, 107 dépendances (267 couples accessibles). Aucun ISBN ni autre champ existant modifié.

## Recherche

Le script `scripts/review/screen_392_editions.py` a recensé 479 champs édition A_REVOIR avec ISBN connu : 370 avaient déjà été interrogés dans les lots 387–391 ou pris en charge indépendamment. Les 109 restants sont sélectionnés par ID, sans nouvelle interrogation des IDs déjà consultés; le script `scripts/review/check_392_authority.py` les interroge dans le catalogue national Sudoc. Les données collectées incluent les ISBN, le support, le titre, le titre de partie, les champs205/214/305 ainsi que les auteurs pour contrôler la correspondance. Les résultats anciens ont aussi été relus sans répétition des requêtes. Il s’agit du premier balayage des ISBN connus, pas d’une preuve d’épuisement de tous les autres catalogues et éditeurs.

Les notices nationales explicitent la deuxième édition de Caldero–Germoni (tome second 2018), corroborée par la quatrième de couverture, la seconde édition Avez, la nouvelle édition enrichie d'exercices de Carrega 1989 (ISBN déjà partagé par le titre 1981), et la seconde édition corrigée Katznelson. Springer identifie les premières éditions exactes de Petazzoni et Sauvageot par ISBN papier. Le champ205 'Nouveau tirage corrigé' de Donato ne prouve pas une nouvelle édition numérotée. Calot est maintenu en réserve car deux notices nationales de 1967/1980 sous même ISBN mentionnent toutes deux le tirage 1986. Lafontaine 1996 possède une mention bracketée de nouvelle édition mais l'éditeur décrit 2010 comme nouvelle édition consécutive à la première, donc pas de choix d'ordinal.

Le parent a confronté les sources archivées au catalogue et aux autorités. Le titre français exact de Gramain, PUF 1971, est corroboré par deux bibliothèques et une citation universitaire 2004; la première édition française Raisonnements divins 2002 précède la bibliographie 2005, laquelle cite spécifiquement la traduction de la deuxième édition anglaise. Rubinstein seul correspond à l'édition Wiley 1981 avant la deuxième, dotée d'un co-auteur en 2007; la notice de Wiley et l'institution confirment l'identité. Gonnord/Tosel 1998 est corroboré par les sources exactes, mais l'ISBN reste sur la notice distincte 3031. Van der Vaart reste HOLD_DATE : Cambridge distingue hardcover 1998 et paperback 2000, tous deux avant la bibliographie 2005, sans indication de support.

La réserve historique Ducrocq/Warusfel 2666 (années 2000/2001) est levée par le champ214 DL2000 et le champ305, qui distingue explicitement les tirages 2001 et 2003. La raison historique et sa preuve sont conservées dans le motif actualisé; il s'agit de l'année bibliographique, pas de l'impression d'un exemplaire détenu. En revanche Deschamps/Warusfel 2655 reste HOLD_DATE : catalogue national identifie 1999 et une notice distincte de tirage corrigé en 2000, PubliMath indique une troisième édition 2000. Ni date ni ordinal ne sont attribués. Les autres réserves historiques demeurent intactes.
Le balayage s'est terminé : 109 tentatives distinctes, quinze réponses HTTP503 documentées et conservées, aucune répétition forcée. Les 94 autres requêtes ont fourni leurs réponses, y compris d'éventuelles listes vides; la présence d'un ISBN dans une réponse n'est jamais suffisante pour une décision. Schwartz 3056 reste HOLD_EDITION : 1966 révision, 1998 facsimilé et un résultat de titre distinct sous identifiant partagé; date 1997 protégée. La date de publication 3167 demeure sous réserve : Sudoc DL1996 sans preuve explicite de la nature du tirage 1997.

## Résultat

| Champ | Avant | Ajout | Après |
|---|---:|---:|---:|
| ISBN renseignés | 795 | 0 | 795 |
| Années renseignées | 1 127 | 5 | 1 132 |
| Éditions renseignées | 434 | 7 | 441 |

11 notices changées, 12 valeurs ajoutées. CSV `data/review/editions-392.csv`, empreinte canonique `97ceb88ccd9ba44811c7687d47c439868c81910398bce3b32775b616e141e4ed`. File durable préservant ses 3 288 clés : 2 979 A_REVOIR, 43 HOLD_DATE, 45 HOLD_EDITION, 115 AJOUT_386, 15 AJOUT_387, 38 AJOUT_388, 10 AJOUT_389, 18 AJOUT_390, 13 AJOUT_391 et 12 AJOUT_392. Les résultats négatifs non conclusifs ne sont pas déclarés définitivement épuisés; le journal mémorise les IDs interrogés et les erreurs, et les pistes d'autres sources restent possibles.

## Validation

Le script `scripts/bash/restore_392_metadata_test.sh` restaure l'archive publiée 391 dans un cluster isolé PostgreSQL17.12. Contrôle du CSV et des identités, aperçu puis application, six refus attendus (identité/éditeur/ISBN modifiés, annulation prématurée, application répétée, valeur modifiée), annulation et réapplication, comparaison de tous champs non modifiés, 21 empreintes protégées et 23 empreintes identiques à l’annulation, validation du graphe et des compteurs. Journal `logs/metadata/392_metadata_execution.md`. Aucune écriture distante ou publique par l'agent; intégration et vérification de l'entrée utilisateur par le parent.
