# Checkpoint 409 — dates et éditions vérifiées

Base : catalogue 408, commit final `c0297ed27deb8e6fdc61e284078ce390cc4faad2`. Revue en copie isolée sans modification distante. Huit notices existantes, deux années de publication et six indications d’édition, sans écrasement ni attribution d’ISBN. Le catalogue atteint **1 257 années, 518 éditions et 796 ISBN**.

Les huit décisions de champ sont consignées avec URL et motif dans `data/review/date-edition-decisions-409.csv`. Les citations originales restent intactes. Le filtre `scripts/review/screen_409_new.py` a identifié 359 notices sans ISBN ni année après exclusion des décisions et des revues explicites antérieures; c’est un filtre de pistes, pas 359 manifestations résolues. Résultats dans `logs/metadata/409_new_candidates.txt`, cas examinés mais non retenus dans `data/review/date-edition-review-409.tsv`.

| Notice | Ajout | Justification |
|---|---|---|
|1272 Merlin|Nouvelle édition|Mention explicite dans PDF Lyon ligne217, titre complet, cote; bibliothèque confirme. Divergence de date maintenue.|
|1902 Ladegaillerie|2004|Trois sources concordantes, édition d'exercices distincte du cours, éditeur et Mostaganem.|
|2280 Madère|1998|Deux sources concordantes et éditeur exact, rapport de jury 2006.|
|1078 Stein/Shakarchi|1st edition|ISBN exact et deux syllabi universitaires indépendants, national confirme l'identité.|
|484 Aubin|Traduction de la 1re édition anglaise (1979) pour le cours|ISBN tome2 et lien national, exercices originaux distingués.|
|2561 Aubin|Traduction de la 1re édition anglaise (1979)|ISBN tome1 et lien national, Wiley confirme chronologie.|
|1455 Hirsch/Lacombe|Nouvelle présentation de l’édition de 1997|ISBN exact et éditeur Hachette explicitement nouvelle présentation.|
|722 Hirsch/Lacombe|1re édition|Masson1997, identité institutionnelle et bibliographie universitaire explicite.|

Les qualificatifs de traduction renvoient à l’édition du texte source, et non à un ordinal français. Aucune modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés. Les anciennes réserves ISBN restent en vigueur.

## Contrôles

3288 clés de revue stables, 2762 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 423 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/409_generation.txt` et `409_queue_check.txt`. SQL réversible avec prévisualisation, refus explicites, application, annulation et réapplication. Le test négatif modifie volontairement l'ISBN de la notice 484 dans une transaction qui doit être refusée. Le journal d'exécution résume les résultats effectivement observés. Publication/déploiement et leur vérification à la charge de l'agent principal.

Validation PostgreSQL 17.12 réussie (`logs/metadata/409_metadata_test.txt`) : 6 refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante.
