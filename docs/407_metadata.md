# Checkpoint 407 — dates et éditions vérifiées

Base : catalogue 406, commit final `5a05da82ea9c68ef4d01e017eff085d530597527`. Revue en copie isolée sans modification distante. Neuf notices existantes, trois années de publication et six indications d’édition, sans écrasement ni attribution d’ISBN. Le catalogue atteint **1 250 années, 509 éditions et 796 ISBN**.

Les neuf décisions de champ sont consignées avec URL et motif dans `data/review/date-edition-decisions-407.csv`. Les citations originales restent intactes. Le filtre `scripts/review/screen_407_new.py` a identifié 375 notices sans ISBN ni année après exclusion des décisions et des revues explicites antérieures; c’est un filtre de pistes, pas 375 manifestations résolues. Résultats dans `logs/metadata/407_new_candidates.txt`, cas examinés mais non retenus dans `data/review/date-edition-review-407.tsv`. Les dates ne sont pas déduites d'un copyright ni d'une simple édition homonyme.

| Notice | Ajout | Justification |
|---|---|---|
|2632 Cormen et al.|2e édition|Archive physique Rennes 2007, quatre auteurs dont Stein, immuable entre 2002 et mise à jour 2004; 3e française 2010 hors fenêtre. Date laissée vide.|
|2701 Gantmacher|1966|Tome1 Dunod explicite; bibliothèques et notice nationale identifient l'édition physique 1966, distincte du fac-similé collectif Gabay1990.|
|2702 Gantmacher|1966|Tome2 Dunod explicite; bibliothèques corroborent 1966 et titre du volume, Gabay distinct.|
|2925 Winskel|1993|Inventaire physique Rennes, MIT Press date identique pour les deux reliures 1993, KIT confirme les deux identifiants.|
|559 Sage|Version du 30 mai 2013 (468 p.)|ISBN imprimé exact, version finale explicitement précisée sur la page du livre, Sudoc et Publimath corroborent.|
|733 Jacod/Protter|Traduction de la 2e édition anglaise|Coauteur, éditeur et notice Sudoc avec lien explicite vers la deuxième édition.|
|754 Lang|Traduction de la 2e édition anglaise|Tome2 français et ISBN exacts, traduction autorisée de l'édition anglaise Addison-Wesley1971 explicitement liée.|
|842 Petkovšek/Wilf/Zeilberger|1st edition|Routledge et métadonnées licenciées explicitement première édition, ISBN exact.|
|939 Vinberg|Traduction de la 2e édition russe (2001)|Lien national vers original russe, bibliographie scientifique MathNet et auteur.|

Les qualificatifs de traduction renvoient à l’édition du texte source, pas à l'ordinal de la traduction. Aucune modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés. Les anciennes réserves ISBN restent en vigueur.

## Contrôles

3288 clés de revue stables, 2778 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 407 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/407_generation.txt` et `407_queue_check.txt`. Les sorties provisoires à huit notices sont conservées; l'ajout du neuvième candidat a précédé tout test PostgreSQL. SQL réversible avec prévisualisation, refus explicites, application, annulation et réapplication. Le test négatif modifie volontairement l'ISBN de la notice 559 dans une transaction qui doit être refusée. Le journal d'exécution résume les résultats effectivement observés. Publication/déploiement et leur vérification à la charge de l'agent principal.

Validation PostgreSQL 17.12 réussie (`logs/metadata/407_metadata_test.txt`) : 6 refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante.
