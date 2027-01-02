# Checkpoint 410 — indications d’édition vérifiées

Base : catalogue 409, commit final `2dde244cc14e65ac78716ea59f51ea0c50f36bcf`. Revue en copie isolée sans modification distante. Neuf notices existantes, neuf indications d’édition, sans écrasement ni attribution d’ISBN ou d'année. Le catalogue atteint **1 257 années, 527 éditions et 796 ISBN**.

Les neuf décisions de champ sont consignées avec URL et motif dans `data/review/date-edition-decisions-410.csv`. Les citations originales restent intactes. Le filtre `scripts/review/screen_410_new.py` a identifié 353 notices sans ISBN ni année après exclusion des décisions et des revues explicites antérieures; c’est un filtre de pistes, pas 353 manifestations résolues. Résultats dans `logs/metadata/410_new_candidates.txt`, cas examinés mais non retenus dans `data/review/date-edition-review-410.tsv`. Plusieurs années restent indéterminées; ne pas convertir une année de tirage en année de publication.

| Notice | Ajout | Justification |
|---|---|---|
|753 Lang, tome 1|Traduction de la 2e édition anglaise|Notice imprimée du tome1 à Ziguinchor explicite le texte source Addison-Wesley1971.|
|2767 Lang, tome 1|Traduction de la 2e édition anglaise|Rennes H43, même traduction seule autorisée; aucune date française ni ISBN choisi.|
|2768 Lang, tome 2|Traduction de la 2e édition anglaise|Rennes H44, lien national vers l'édition source et bibliothèques.|
|789 Makarov et al.|Traduction française du russe|ISBN exact et langue source/translator attestés dans notice nationale et Publimath.|
|1381 Kostrikin/Manin|Traduction française du russe|ISBN exact et source linguistique explicite, catalogue Cassini et Animathor.|
|2983 Engel|2e édition française (traduction révisée de l’allemand)|National, APMEP et Cassini concordants; ne pas inférer ordinal allemand.|
|1617 Hirsch/Lacombe|Nouvelle présentation|Sudoc exact avec mention d'édition explicite; ne pas confondre tirages ultérieurs et édition.|
|2909 Turing/Girard|Recueil commenté avec traductions françaises des articles de Turing|National/Publimath confirment composition et commentaire original; aucune traduction imputée à la contribution de Girard.|
|1720 Audin|1re édition EDP Sciences|Éditeur identifie exactement première édition EDP numérique (EAN PDF exact), plateforme corroborée; édition Belin antérieure distincte.|

Les qualificatifs de traduction renvoient à l’édition du texte source, et non à un ordinal français. Aucune modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés. Les anciennes réserves ISBN restent en vigueur.

## Contrôles

3288 clés de revue stables, 2753 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 432 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/410_generation.txt` et `410_queue_check.txt`. Les sorties de génération à huit notices restent préservées sous les noms `*_provisional.txt`; l'ajout du neuvième candidat a précédé toute exécution PostgreSQL. SQL réversible avec prévisualisation, refus explicites, application, annulation et réapplication. Le test négatif modifie volontairement l'ISBN de la notice 789 dans une transaction qui doit être refusée. Le journal d'exécution résume les résultats effectivement observés. Publication/déploiement et leur vérification à la charge de l'agent principal.

Validation PostgreSQL 17.12 réussie (`logs/metadata/410_metadata_test.txt`) : 6 refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante.
