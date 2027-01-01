# 342 — Compléter les ISBN sans modifier les autres métadonnées

Point de départ : manifeste 341 `07a641bd55d35ff21913db6636a3f3ff095df609`,
source `6f80914578e00692884b69e26fb437cf6cf021cf`, journal main
`192460ef974f4aaf6729de29d15b83346d2e48a5` ; SHA-256 archive
`fe594b9d582fcd3450d9a465bec694cc1e4b46de43375d693f3d0eab9e73a86f`.
Projection publiée SHA-256 `53741ce73b56b42cfcddc2bf9b899f44a7557fc58a86072a237ea266a8c666cd`.

## Décisions

24 ajouts vérifiés, exclusivement sur des ISBN NULL (16 papier, 8 numériques).
Les 2 320 notices passent de 603 à 627 ISBN renseignés (1 717 à 1 693 NULL).
Les 1 328 années, 1 960 éditions et 64 domaines NULL restent inchangés, comme les auteurs,
les titres, les citations, les stocks, les relations et le graphe (107 arcs, 267 couples accessibles).
Le [CSV exact](../data/review/editions-342.csv) contient les sources de chaque attribution,
les champs attendus et les valeurs finales. SHA-256 canonique :
`29ac2ed1c12785820225ee974e9898b186c15c563cf0577bff447d07f38e2f52`.

| Support | Notice | ISBN-13 |
|---|---:|---|
| Papier | 462 | 9780486682525 |
| Papier | 610 | 9782100054121 |
| Papier | 848 | 9783540407140 |
| Numérique | 1696 | 9782340044890 |
| Numérique | 1701 | 9782759823789 |
| Numérique | 1706 | 9782340100305 |
| Numérique | 1707 | 9782340057012 |
| Numérique | 1709 | 9782340073654 |
| Numérique | 1710 | 9782759823932 |
| Numérique | 1711 | 9782340044906 |
| Numérique | 1720 | 9782759801800 |
| Papier | 1925 | 9782340105539 |
| Papier | 1926 | 9782340105683 |
| Papier | 1927 | 9782340069756 |
| Papier | 1941 | 9782383952381 |
| Papier | 1942 | 9782383952466 |
| Papier | 1944 | 9782100795567 |
| Papier | 1949 | 9782340022904 |
| Papier | 1956 | 9782100498314 |
| Papier | 1957 | 9782100056682 |
| Papier | 1961 | 9782729857073 |
| Papier | 1962 | 9782130486923 |
| Papier | 2040 | 9783540412793 |
| Papier | 2565 | 9782225840012 |

Les témoins anciens sont particulièrement utiles : les rapports du jury 2017 (p.60) et
2019 (p.86) identifient précisément l'ISBN de l'édition de Prasolov 848, contrairement
à l'édition souple 2009 ; l'ISBN de 610 figure aussi au rapport 2019 p.77 et celui
de 2565 p.71. Cela identifie la manifestation bibliographique, pas le tirage ni
l'exemplaire individuel de 2026. Les cotes physiques contenues dans le HTML IREMS
permettent de distinguer les notices de bibliothèque de simples recommandations,
notamment Ruget 2040 (03.38 RUG 01), les deux Nourdin et les versions papier/
numérique de Rouyer. Aucune date ne doit être déduite d'une cote.
Pour les ebooks CY, documentaire distinct : [audit des liens CY](342_cyu_isbn_audit.md).
Le docid ScholarVox 88870482 relie précisément 1701 à l'eISBN 9782759823789 et
non à l'autre format ; 1719 est maintenu NULL (éditeur Vuibert normalisé, édition
numérique attestée De Boeck). Le crédit incomplet de 1707 n'est pas réécrit.
Les notices proches restent distinctes et ne reçoivent pas l'ISBN d'une autre notice.

## File de recherche durable

La [file de 1 717 ISBN manquants de la base 341](../data/review/isbn-queue-342.csv)
est régénérable avec `scripts/review/isbn_queue_342.py`. Elle conserve identifiants,
titres, auteurs, citations originales, candidats à doublon issus de 341, preuves/raisons
et pointeurs dans les revues précédentes. Partition exhaustive des IDs de départ :

| Statut | Nombre |
|---|---:|
| AJOUT_342 | 24 |
| HOLD_CONCRET | 124 |
| MENTION_HISTORIQUE_A_RELIRE | 662 |
| IDENTITE_A_PRECISER | 249 |
| A_REVOIR | 658 |

Priorités indicatives : 157 papier daté, 503 papier sans date, 51 liens numériques,
267 datés sans indication de support et 739 à identité à préciser. Les priorités
sont des filtres de tri, pas des preuves du support ou de l'identité. Les mentions
historiques sont des **pointeurs heuristiques**, qui peuvent coïncider avec d'autres
numéros et doivent être relus ; elles ne constituent pas une conclusion individuelle.
Les 17 cas papier daté et 14 liens numériques classés A_REVOIR sont de bons premiers
candidats pour la prochaine passe ; relire aussi les 54 et 20 pointeurs correspondants.
Les 1 693 ISBN toujours vides ne sont donc pas tous épuisés.
Ne relancer une recherche concrètement bloquée qu'avec un nouvel indice discriminant.
Les 1951/1953 (cotes et volume II ambigus), 1955 (date/cote) et 1963 (Avez 1992,
ISBN 1997 distinct) restent vides. Les 1700 (couverture 4e vs ISBN 3e),
1708 (docid sans ISBN numérique exact), 1718 (seule couverture papier),
1207/1671/1981 (sources mixtes), ainsi que 1719, restent vides.
Les conflits de reliure, de support ou d'édition précédemment confirmés et les
collisions ISBN-10/13 continuent de bloquer toute attribution arbitraire.

## Validation et réversibilité

Générateur : `scripts/review/metadata_342.py` ; preview, migration et annulation
dans `sql/data/342_metadata*.sql`. Les scripts vérifient la liste exacte des notices,
les anciennes valeurs, la validité et unicité de chaque ISBN canonique sur catalogue
complet. Ils refusent les états inattendus ; seule la substitution autorisée est possible.
Test isolé PostgreSQL 17.12 depuis l'archive 341 :
`scripts/bash/restore_342_metadata_test.sh`.
Voir le [journal](../logs/metadata/342_metadata_execution.md) pour les résultats
effectivement exécutés, y compris tests de rejet, annulation et rejeu. Aucun test
historique ni archive existante modifié. La procédure d'export et la vérification
des sites publics sont prises en charge au niveau de la publication combinée.
