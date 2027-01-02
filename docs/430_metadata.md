# Checkpoint 430 — éditions établies

Base : catalogue 429, manifeste `cc4de2403dc2cf3b992c90ca102e057fb3c4f9aa`. Projection de staging vérifiée. Le filtre `screen_430_dated.py` conserve 270 notices sans ISBN, année renseignée et édition à revoir, après exclusion des revues individuelles.

- 183 : Arora et Barak, *Computational Complexity*. Nouvelle preuve institutionnelle de la première édition Cambridge 2009, éditeur réunissant les supports papier et numérique du même texte. Aucun choix d'année, de support ou d'ISBN.
- 398 : Remmert, première édition anglaise traduite de l'allemand, ordinal éditeur Springer commun aux supports et traduction confirmée par KIT, CiNii et recension contemporaine. Aucun transfert d'ISBN de 1062.
- 1267 : Marco/Lazzarini, Mathématiques L1, 1000 tests et exercices corrigés. Le titre exact et le fonds physique Lyon daté 2010 excluent la deuxième édition datée 2013. La première édition est explicitement datée 13 juin 2007 dans le catalogue universitaire sur l'ISBN de la manifestation déjà identifié ailleurs. Pas de transfert d'ISBN ni affectation d'exemplaires.
- 1448 : Demailly, deux références Barrier explicitement datées 1996, collection Grenoble Sciences. Persée et catalogue universitaire distinguent la nouvelle édition de 1996, commune aux deux identifiants de coédition, par rapport à 1991 et 2006. Le libellé Nouvelle édition (1996) est conservateur, sans ordinal supposé.
- 1496 : Demazure, seule référence Barrier explicitement Cassini 2009. Le dépôt national de la deuxième édition 2008, la liste institutionnelle d'acquisitions 2009 et l'éditeur convergent vers le même titre et la deuxième édition revue de l'ISBN déjà conservé en 607. Pas de date de tirage présumée, aucune modification de l'année existante.

Les dix réserves de la revue sont documentées dans `date-edition-review-430.tsv`, notamment 1538 et 1081 (titres abrégés et conflit avec 1475), 1444 (sources fusionnées de part et d'autre de la nouvelle édition 2007), 968/972 (version électronique non identifiée précisément), 1450/1465/1502/1504 (plusieurs sources génériques et éditions possibles), 1271 (ordinal non attesté). La cohorte complémentaire a retenu 183 et 398 avec nouvelles sources institutionnelles.

Cinq libellés ajoutés exclusivement dans des champs NULL. Totaux **1268 années, 647 éditions, 796 ISBN**. Les 3288 clés de revue restent présentes : 2625 A_REVOIR, 55 HOLD_DATE, 45 HOLD_EDITION et 563 ajouts cumulés. Aucun changement de titre, d’auteur, de sujet, de volume, de citation, de stock, d’ISBN, de date existante ou de dépendance.

## Vérification

Aperçu, application, annulation et rejeu : procédure isolée PostgreSQL 17.12 port 55548. Empreintes du CSV et de la file dans `logs/metadata/430_queue_check.txt` et canonique dans `logs/metadata/430_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/430_metadata_test.txt`, exit 0.
