# 344 — ISBN des références papier de la malle Lyon 2010

Point de départ vérifié : journal main `0549801769650cf50b4ecd48d0ce8c6d8c6cda68`,
manifeste `de71ceb6b5e5dda56501e2a717593a49c04e8500`, source
`4d7bcc974930d7344aedc84e2aba7fb62f128e42`, archive 343 SHA-256
`31980a849b992defd374497d3c202aa5dcc91a0c5d47f7553b586cce188345f8`.
Projection 343 SHA-256 `530bb90f30b270bda9caf83eeabc0dfc8b1c96088a037200646aa6ec7c324dcd`.

## Résultat

52 références précédemment non examinées, priorité papier sans date,
toutes issues de la [malle de Paris 2010, Lyon 1 et IREM Lyon](../data/original/pdf/agregmaths.free.fr__doc__divers__malle-lyon.pdf),
dans la plage 1140–1320 (40 dans 1140–1270, 12 dans 1271–1320).
Ce document porte un en-tête explicite « MALLE de PARIS 2010 » ; ses cotes
attestent le caractère physique des documents, et excluent toute nouvelle
édition publiée après cette date. Une cote ou une année d'édition ne prouve
cependant pas la date de tirage de l'exemplaire.

16 ISBN ajoutés, 36 réserves documentées. 651/2 320 notices (28,1 %) ont
maintenant un ISBN ; 1 669 restent NULL. Aucune autre métadonnée modifiée :
1 328 années, 1 960 éditions et 64 domaines NULL restent inchangés,
ainsi que 3 221 citations, stocks, contributeurs, 107 arcs et 267 couples accessibles.

| Notice | ISBN-13 papier |
|---:|---|
|1151|9782729886387|
|1158|9782100059409|
|1188|9782842450175|
|1200|9782130366478|
|1213|9782729867652|
|1214|9782729800543|
|1215|9782100522538|
|1219|9782842250928|
|1225|9782705614454|
|1239|9780198572213|
|1249|9782738111388|
|1251|9780821834473|
|1253|9782729814168|
|1262|9782729806798|
|1287|9782729895006|
|1307|9782729806071|

Voir [editions-344.csv](../data/review/editions-344.csv) pour les valeurs exactes
et les preuves d'identification par ligne (éditeur, bibliothèque, recension
contemporaine ou source primaire), SHA-256 canonique
`a0af28ef9a53a711b4ccb006fa324b2576c628cfbba489c638207da07126c5bc`.
Aucune nouvelle date, édition ou langue inférée.

Les nouveaux ISBN 1188 Delahaye (2000 papier, 2012 deuxième édition),
1215 Filbet (2009, 2013 deuxième édition), 1219 FGN Algèbre III (2008,
2013 deuxième édition), 1239 Grimmett/Stirzaker (2001, 2020 édition
suivante), et 1287 Pabion (1995, 2013 édition suivante) bénéficient
particulièrement de la limite documentaire 2010. Les deux volumes distincts
Ferrier/Raboin (1213, 1214) et Bayen/Margaria tome II (1151) sont également
désambiguïsés par le libellé original de la malle.
La recension EMS 2000 de Fresnel (1225) fournit le même ISBN-10 que
l'ISBN-13 de la version imprimée, distincte du PDF. L'édition francophone
PUF de Dixmier (1200) a le même identifiant dans les références 1981 et
1997, sans supposer de tirage et sans transférer l'ISBN de la traduction
anglaise.

Les réserves excluent les doublons d'ISBN, les éditions concurrentes
antérieures à 2010 (Bouleau, Crouzeix/Mignot, Delode, FGN Algèbre II,
Gourdon, Ouvrard, Hodge/Pedoe, Stoer/Bulirsch, Sturmfels), les contradictions
d'éditeur et les références sans identification ISBN exacte.
Les références de recommandation ou de jury génériques restent distinctes,
même si un ouvrage semblable est désormais identifié grâce à un document
physique daté indépendant.

## File durable

[File 344](../data/review/isbn-queue-344.csv) : 1 717 IDs initialement sans ISBN,
les lignes déjà résolues gardent statut, date, checkpoint et ISBN. Les
52 décisions nouvelles sont également consignées dans
[isbn-review-344.csv](../data/review/isbn-review-344.csv).
La file 343 reste intacte, et ses anciennes raisons et preuves sont conservées.

| Statut | Nombre |
|---|---:|
| AJOUT_342 | 24 |
| AJOUT_343 | 8 |
| AJOUT_344 | 16 |
| HOLD_CONCRET | 257 |
| MENTION_HISTORIQUE_A_RELIRE | 588 |
| IDENTITE_A_PRECISER | 249 |
| A_REVOIR | 575 |

Priorité papier non daté : 266 A_REVOIR, 149 pointeurs à relire, 40 réserves
concrètes, 32 identités insuffisantes, 16 ajouts. La prochaine passe peut
traiter les autres lignes Lyon après 1320 puis Rennes 2007, en utilisant le
document original pour rechercher de nouveaux éléments discriminants.
Les priorités et les pointeurs historiques sont des outils de tri, pas
des preuves. Les réserves concrètes ne devraient pas être relancées sans
nouvel indice. La recherche globale n'est pas épuisée.

## Exécution

Générateurs `scripts/review/isbn_decisions_344.py`,
`scripts/review/isbn_queue_344.py`,
`scripts/review/build_metadata_344.py`, `scripts/review/metadata_344.py`.
Migration réversible et prévisualisation `sql/data/344_metadata*.sql`.
Le test `scripts/bash/restore_344_metadata_test.sh` restaure l'archive
343 dans une base de test PostgreSQL 17 isolée, vérifie le CSV canonique,
les valeurs exactes, le refus des conflits ISBN-10/13, la préservation des
champs protégés, l'annulation et le rejeu.
Voir le [journal exécuté](../logs/metadata/344_metadata_execution.md)
pour les résultats effectivement obtenus. Aucun fichier de test historique,
archive ni source originale modifié. Aucun push ni déploiement ici.
