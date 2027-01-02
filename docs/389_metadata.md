# 389 — mentions d’édition sur manifestations identifiées

Base checkpoint 388 vérifié, 795 ISBN, 1 118 années, 402 mentions d’édition. 2 320 notices, 3 221 citations, 107 dépendances (267 couples accessibles). Aucun ISBN ni autre champ existant modifié.

## Recherche

Le script `scripts/review/screen_389_editions.py` a recensé 522 champs édition A_REVOIR avec ISBN connu : 106 notices déjà interrogées en 387/388, 416 non interrogées. Les anciens résultats sont réexaminés sans requêtes répétées. Sept contextes ont été extraits des anciens logs, incluant tirages, mentions ambiguës et une occurrence non pertinente du terme 205 dans une donnée chiffrée. Les 100 nouvelles requêtes au Sudoc sur ISBN précis sont distinctes de 387/388; 5 erreurs HTTP (1 404, 4 503) ont été préservées, non contournées. Sept recherches éditeurs/institutions ont complété ces résultats, et le parent a confirmé d’autres cas précis par preuves auteur, éditeur ou catalogue indépendant. Les logs des pages publiques ont été filtrés avant publication pour ne conserver que les extraits bibliographiques pertinents, sans script frontend ni coordonnées; le texte brut est conservé localement.

Ne pas assimiler un tirage, un volume ou une nouvelle présentation à une édition numérotée. Les neuf ajouts sont appuyés par les mentions nationales 205 ou les mentions exactes des éditeurs/auteurs. Les qualifiants non ordinaux de 462 et 482 (réédition corrigée non abrégée, édition en fac-similé) sont explicitement attestés par les notices et corroborés par les éditeurs. Pour 853, la page de titre française et le site académique de l’autrice attestent deuxième édition 2010 malgré le numéro 5 affiché sur la fiche Springer. Pour 1306, le site académique de l'auteur confirme premier ouvrage 2009, second 2012; la couverture originale 2009 porte l'ISBN exact. Pour 1239, les deux preuves de première main divergent (bibliographie personnelle 1e et couverture OUP hébergée par auteur 2e) : aucune ordonnance n'est choisie. Pour 604, le seul libellé entre crochets du Sudoc ne suffit pas à attribuer un facsimilé sans corroboration éditoriale exacte.

Le livre 482 possédait déjà l'ISBN du fac-similé Gabay grâce à 345 mais l'année était HOLD_DATE en 386 en raison de l'ambiguïté original/reproduction. Le nouveau record national exact 004095766 indique DL1996 et édition en fac-similé, corroborant la date de la reproduction française de 1962 annoncée par Gabay. Le jury distingue précisément Gabay et Gauthier-Villars. L'année 1996 est celle de cette manifestation, non celle d'un tirage individuel. La raison historique et l'ancienne preuve sont intégralement conservées dans le motif actualisé. Aucune autre réserve antérieure n’est modifiée.

## Résultat

| Champ | Avant | Ajout | Après |
|---|---:|---:|---:|
| ISBN renseignés | 795 | 0 | 795 |
| Années renseignées | 1 118 | 1 | 1 119 |
| Éditions renseignées | 402 | 9 | 411 |

9 notices changées, 10 valeurs ajoutées. CSV `data/review/editions-389.csv`, empreinte canonique `5d62db2825930636b166c14bc8eee18322e1402177e60f792d6aa3cfe6ad0c32`. Les preuves de décision et réserves spécifiques figurent dans `date-edition-decisions-389.csv`. File durable préservant ses 3 288 clés : 3 045 A_REVOIR, 38 HOLD_DATE, 27 HOLD_EDITION, 115 AJOUT_386, 15 AJOUT_387, 38 AJOUT_388, 10 AJOUT_389. Les résultats négatifs non conclusifs ne sont pas déclarés définitivement épuisés : le log Sudoc mémorise les ID interrogés pour éviter leur réinterrogation automatique.

## Validation

Le script `scripts/bash/restore_389_metadata_test.sh` restaure l'archive publiée 388 dans un cluster isolé PostgreSQL17.12. Contrôle du CSV et des identités, aperçu puis application, six refus attendus (identité/éditeur/ISBN modifiés, annulation prématurée, application répétée, valeur modifiée), annulation et réapplication, comparaison de tous champs non modifiés, 21 empreintes protégées et 23 empreintes identiques à l’annulation, validation du graphe et des compteurs. Journal `logs/metadata/389_metadata_execution.md`. Aucune écriture distante ou publique par l'agent; intégration et vérification de l'entrée utilisateur par le parent.
