# Checkpoint 408 — dates et éditions vérifiées

Base : catalogue 407, commit final `3f4d1f9aa8873c96a5b3075dfc67c4a2fcd3ec79`. Revue en copie isolée sans modification distante. Six notices existantes, cinq années de publication et trois indications d’édition, sans écrasement ni attribution d’ISBN. Le catalogue atteint **1 255 années, 512 éditions et 796 ISBN**.

Les huit décisions de champ sont consignées avec URL et motif dans `data/review/date-edition-decisions-408.csv`. Les citations originales restent intactes. Le filtre `scripts/review/screen_408_new.py` a identifié 366 notices sans ISBN ni année après exclusion des décisions et des revues explicites antérieures; c’est un filtre de pistes, pas 366 manifestations résolues. Résultats dans `logs/metadata/408_new_candidates.txt`, cas examinés mais non retenus dans `data/review/date-edition-review-408.tsv`. Les dates ne sont pas déduites d'un copyright ni d'une simple édition homonyme.

| Notice | Ajout | Justification |
|---|---|---|
|2020 Audin|2006|Nouméa précise L3M1 et EDP; papier et numérique 2006, édition antérieure Belin distincte. Ordinal non attribué.|
|2021 Sorosina|2003; Nouvelle édition|Nouméa précise EdiScience, titre Analyse. Deux témoins institutionnels confirment 2003; mention explicite de nouvelle édition. Dunod1999 porte une collection différente.|
|2022 Sorosina|2004; 2e édition (entièrement refondue)|Nouméa précise titre et EdiScience. BnF et USTO identifient le volume 2004 issu de la refonte des deux volumes publiés chez Dunod.|
|2778 Lehning|1986|Rennes précise tome4 et titre Analyse en dimension finie, Liège et chronologie bibliographique professionnelle concordent.|
|2293 Risler/Boyer|2006|Deux sources d'origine concordantes; éditeur et distributeur donnent même année pour papier et PDF distincts, bibliothèque confirme.|
|1074 Stanley|1st edition|ISBN imprimé exact Wadsworth & Brooks 1986, édition explicitement identifiée dans les préliminaires Cambridge et la bibliographie de l'auteur.|

Aucune modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés. Les anciennes réserves ISBN restent en vigueur.

## Contrôles

3288 clés de revue stables, 2770 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 415 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/408_generation.txt` et `408_queue_check.txt`. SQL réversible avec prévisualisation, refus explicites, application, annulation et réapplication. Le test négatif modifie volontairement l'ISBN de la notice 1074 dans une transaction qui doit être refusée. Le journal d'exécution résume les résultats effectivement observés. Publication/déploiement et leur vérification à la charge de l'agent principal.

Validation PostgreSQL 17.12 réussie (`logs/metadata/408_metadata_test.txt`) : 6 refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante.
