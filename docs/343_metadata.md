# 343 — Deux priorités de recherche ISBN épuisées

Base : journal main `d48c0044e5de1408c8f52a3ebeb86a399af34ffb`,
manifeste 342 `2a8045d5`, source `d0ffe162254d27dee61d5d9abd4e33a03ba11059`.
Archive SHA-256 `1b160c2719f7f3d0270befc1c5d2c945c78d30e161dad5db89a446748515c058`.
Projection 342 vérifiée SHA-256 `ead091fabbe68a7f38dcb36228ae72607e69c52660fc26a36baf9acd0095ffb8`.

## Résultat

105 références examinées individuellement (71 classées « papier daté » et
34 « lien numérique », dont plusieurs liens CY vers un catalogue **papier**).
Relecture ciblée des 74 pointeurs historiques et recherche complémentaire,
ainsi que 31 cas jusque-là A_REVOIR. 8 ISBN ajoutés, 97 réserves concrètes.
Les 1 693 ISBN initialement NULL passent à 1 685 ; 635/2 320 sont renseignés
(27,4 %). Aucun autre champ ni relation modifié. Les 3 221 citations, 64
domaines NULL, 1 328 années NULL, 1 960 éditions NULL et 107 arcs du graphe
(267 couples accessibles) restent inchangés.

| ID | ISBN-13 | Support |
|---:|---|---|
| 984 | 9781784062316 | PDF éditeur |
| 985 | 9781784067014 | PDF éditeur |
| 1204 | 9780534424411 | papier |
| 1257 | 9782100079803 | papier |
| 1654 | 9782748336306 | papier |
| 1661 | 9782729895556 | papier |
| 1668 | 9782749551630 | papier |
| 1680 | 9782340042377 | papier |

Le CSV [editions-343.csv](../data/review/editions-343.csv) détaille les preuves
exactes et les valeurs anciennes/proposées. SHA-256 canonique
`60066bc2b4c6e7009825d0120b65693e6ff40abdc17d4fef68137b2ca744b508`.

Les deux nouveaux imprimés 1204 Durrett et 1257 Lang sont explicitement
numérotés dans le [PDF original Malle de Paris 2010](../data/original/pdf/agregmaths.free.fr__doc__divers__malle-lyon.pdf),
collection physique Lyon 1, avec cotes respectivement 60 et 10 Math. Lyon 1.
Le catalogue 2010 exclut la réimpression 2014 de Lang (ISBN distinct déjà
sur 1513), tandis que les bibliothèques Chlef/Relizane et le catalogue Mollat
identifient la 3e édition française 2004. Pour Durrett, le copyright Cambridge
de l'édition suivante établit la publication 2004 de la troisième édition
Duxbury ; le syllabus KTH de 2007 donne le même ISBN et la même édition,
et CiNii confirme les exemplaires physiques (copyright 2005, même ISBN).
Aucune date de tirage de l'exemplaire Lyon n'est affirmée.
Les deux ISBN ISTE proviennent du support PDF explicitement identifié,
pas de la référence imprimée. Quatre nouveaux ISBN papier CY s'appuient
sur les liens Koha et la couverture exacte de l'archive, corroborés par
l'éditeur ou une bibliothèque indépendante. 1680 papier reste distinct de
1696 ebook. 1294 conserve sa réserve : l'édition troisième de la malle
2010 et la couverture CY récente diffèrent.

## File durable

Conserver la file 342 et la nouvelle [file 343](../data/review/isbn-queue-343.csv),
portant toujours sur les 1 717 IDs initialement sans ISBN en 341.
Le [journal détaillé des 105 décisions](../data/review/isbn-review-343.csv)
note la date, le checkpoint, le statut ancien, la raison et les preuves, y
compris les nouveaux motifs et les liens aux revues antérieures. La file
est régénérée par `scripts/review/isbn_queue_343.py` à partir de la projection
342 vérifiée et des décisions sourcées de `scripts/review/isbn_decisions_343.py`.
Les statuts et preuves de 342 restent accessibles dans les colonnes prior_* et
dans le CSV historique original. Le tri est toujours heuristique : un pointeur
historique nécessite relecture du document, le libellé de priorité ne constitue
pas en soi une preuve du support.

| Statut | Nombre |
|---|---:|
| AJOUT_342 | 24 |
| AJOUT_343 | 8 |
| HOLD_CONCRET | 221 |
| MENTION_HISTORIQUE_A_RELIRE | 588 |
| IDENTITE_A_PRECISER | 249 |
| A_REVOIR | 627 |

Les 157 candidats « papier daté » ont maintenant 18 ajouts cumulés et
139 réserves; les 51 « lien numérique » 14 ajouts cumulés et 37 réserves.
Il n'y a **plus de pointeurs ou de candidats non examinés dans ces deux
classes de priorité**, sans prétendre que les sources mondiales ni le
reste du catalogue sont épuisés. Réexaminer ces réserves exclusivement
lorsqu'apparaît un nouvel indice discriminant.

Prochaine passe : 503 références classées papier sans date, dont 318
A_REVOIR, 149 pointeurs historiques à relire, 32 identités insuffisantes
et 4 réserves concrètes. Concentrer les recherches sur les inventaires
physiques historiques et les éléments exacts de source non exploités,
sans attribuer un tirage sur simple correspondance du titre.

## Validation

Le script `scripts/review/metadata_343.py` génère le CSV depuis la
projection contrôlée. `scripts/review/build_metadata_343.py` réemploie le
modèle SQL et tests existant, calcule le SHA-256 canonique et le nombre
exact de lignes, sans modifier les fichiers 342.
Migration, prévisualisation et annulation indépendantes : `sql/data/343_metadata*.sql`.
Le test `scripts/bash/restore_343_metadata_test.sh` restaure uniquement
la base isolée depuis 342, contrôle les valeurs exactes et les collisions
ISBN-10/13, les empreintes protégées, le rejet des valeurs inattendues,
l'annulation et le rejeu. Voir [journal d'exécution](../logs/metadata/343_metadata_execution.md)
pour les résultats réels. Aucun export ni push ni publication de site dans
cet environnement isolé ; la publication et la vérification des sites sont
gérées séparément.
