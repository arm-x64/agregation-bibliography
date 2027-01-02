# Checkpoint 405 — dates et éditions vérifiées

Base : catalogue 404, commit final `3b1be28623aacc0b24049a48ab3940c9bbe60de2`. Revue en copie isolée, sans modification distante. Huit notices existantes, deux dates de publication et sept indications d’édition ajoutées, sans écrasement ni attribution d’ISBN. Le catalogue atteint **1 244 années, 498 éditions et 796 ISBN**.

## Décisions et témoins

Les neuf décisions de champ sont consignées avec URL et motif dans `data/review/date-edition-decisions-405.csv`. Les citations originales sont préservées et citées dans `editions-405.csv`. La nouvelle passe lexicale `scripts/review/screen_405_new.py` a identifié 397 notices sans ISBN ni année, après exclusion des décisions et des revues explicites antérieures; c’est un filtre de pistes, pas 397 manifestations résolues. Le fichier `logs/metadata/405_new_candidates.txt` reproduit le criblage et `data/review/date-edition-review-405.tsv` distingue les nouvelles recherches non concluantes. Les dates ne sont pas déduites d'un copyright ni d'une simple édition homonyme.

| Notice | Ajout | Justification |
|---|---|---|
|161 Soare|1st edition|Springer précise l’édition 1 du titre exact; le nouvel ouvrage de 2016 porte un autre titre. Formats anciens et récents non arbitrés.|
|284 Nielson/Nielson|2007; 1st edition|L’éditeur identifie explicitement l’édition 1 et les publications papier et électronique en avril 2007.|
|2192 Schrijver|1st edition|Catalogue Wiley et cours institutionnel Johns Hopkins concordent; dates de reliure divergentes non attribuées.|
|2647 Dehornoy|1993|Inventaire physique historique Rennes, titre et éditeur exacts; CIRM/BnF confirment 1993. Identifiants imprimés non arbitrés.|
|228 Salomaa|Traduction de l’édition anglaise de 1985|Notice nationale française liée à Computation and automata et catalogue Cambridge.|
|681 Gindikin|Traduction de la 2e édition russe corrigée (1985)|Lien national vers l’édition russe explicitement numérotée et corrigée.|
|849 Prasolov|Traduction de l’édition anglaise de 1994|Lien national, notice AMS de l’original, WorldCat.|
|2732 Halmos|Traduction de l’édition anglaise de 1991|Lien national, publication MAA, bibliographie universitaire.|

Les qualificatifs de traduction renvoient à l’édition du texte source, et non à un ordinal français. Pas de modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés. Les anciennes réserves ISBN restent en vigueur.

## Contrôles

3288 clés de revue stables, 2795 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 390 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/405_generation.txt` et `405_queue_check.txt`. SQL réversible avec prévisualisation, refus explicites, application, annulation et réapplication. Le test négatif modifie volontairement l'ISBN de la notice 228 (une cible disposant d'un ISBN préexistant) dans une transaction qui doit être refusée. Le journal d'exécution résume les résultats effectivement observés. La publication/déploiement et leur vérification sont à la charge de l'agent principal.

Validation PostgreSQL 17.12 réussie (`logs/metadata/405_metadata_test.txt`) : 6 refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante.
