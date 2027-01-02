# Checkpoint 406 — dates et éditions vérifiées

Base : catalogue 405, commit final `d861e8d38a09f4dfa09c4c498db3d38d3d78418a`. Revue en copie isolée sans modification distante. Huit notices existantes, trois années de publication et cinq indications d’édition, sans écrasement ni attribution d’ISBN. Le catalogue atteint **1 247 années, 503 éditions et 796 ISBN**.

Les huit décisions de champ sont consignées avec URL et motif dans `data/review/date-edition-decisions-406.csv`. Les citations originales restent intactes. Le filtre `scripts/review/screen_406_new.py` a identifié 383 notices sans ISBN ni année après exclusion des décisions et des revues explicites antérieures; c’est un filtre de pistes, pas 383 manifestations résolues. Résultats dans `logs/metadata/406_new_candidates.txt`, cas examinés mais non retenus dans `data/review/date-edition-review-406.tsv`. Les dates ne sont pas déduites d'un copyright ni d'une simple édition homonyme.

| Notice | Ajout | Justification |
|---|---|---|
|427 Francinou/Gianella/Nicolas|2021|Citation originale précise nouvelle édition et volume 2; éditeur et BnF exacts. L'ancienne série est distincte.|
|481 Artin|Traduction de l’édition anglaise de 1957|Lazard, traduction Gauthier-Villars confirmée par CREM; original anglais Interscience1957 recensé par le CERN. Dates françaises 1962/1978 non arbitrées.|
|1139 Alessandri|1999|Titre exact et auteur, fonds physique lyonnais et citation Dadoun; Publimath, recension contemporaine et bibliothèque.|
|1199 Di Menza|2009|Fonds physique lyonnais en 2010; auteur CNRS, Cassini et deux bibliothèques corroborent l'unique titre imprimé.|
|761 Lax|1st edition|ISBN imprimé exact Wiley, métadonnées de l'édition numérique autorisée indiquant explicitement première édition et référence imprimée.|
|843 Pevzner|1st edition|Notice Wellcome et recension contemporaine du titre exact associée à l'ISBN imprimé.|
|3015 Dym/McKean|1st edition|ISBN imprimé Academic Press1972, date dans citation originale, thèse universitaire citant explicitement première édition.|
|2427 Demailly|1re édition|ISBN et première publication PUG1991, CIRM et thèse universitaire précisant la première édition de septembre1991.|

Les qualificatifs de traduction renvoient à l’édition du texte source, pas à l'ordinal français. Aucune modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés. Les anciennes réserves ISBN restent en vigueur.

## Contrôles

3288 clés de revue stables, 2787 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 398 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/406_generation.txt` et `406_queue_check.txt`. SQL réversible avec prévisualisation, refus explicites, application, annulation et réapplication. Le test négatif modifie volontairement l'ISBN de la notice 761 dans une transaction qui doit être refusée. Le journal d'exécution résume les résultats effectivement observés. Publication/déploiement et leur vérification à la charge de l'agent principal.

Premier test terminé avec succès; la précision bibliographique de la notice 761 a ensuite été corrigée (exemplaire relié, national Sudoc exact) sans modifier les nouvelles valeurs. Les sorties initiales sont conservées sous les noms `406_*_initial.txt`, puis les contrôles complets ont été relancés avec le nouveau CSV et sa nouvelle empreinte.

Validation finale PostgreSQL 17.12 réussie (`logs/metadata/406_metadata_test.txt`) : 6 refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante.
