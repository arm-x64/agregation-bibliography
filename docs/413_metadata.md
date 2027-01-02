# Checkpoint 413 — année et indications d’édition vérifiées

Base : catalogue 412, commit final `f233d17926138866fa768d3055a51de889f68c67`. Revue en copie isolée sans modification distante. Neuf notices existantes, une année et neuf indications d’édition sans écraser une valeur ni attribuer d’ISBN. Le catalogue atteint **1 261 années, 551 éditions et 796 ISBN**.

Le filtre `scripts/review/screen_413_new.py` a identifié 331 notices sans année ni ISBN après exclusion des cas déjà étudiés : il s’agit de pistes, pas de manifestations identifiées. Les résultats sont dans `logs/metadata/413_new_candidates.txt`. Les dix décisions de champ sourcées sont consignées dans `data/review/date-edition-decisions-413.csv`; les incertitudes conservées dans `data/review/date-edition-review-413.tsv`. Les citations originales restent intactes.

| Notice | Ajout | Justification |
|---|---|---|
|565 Chabat|Traduction française du russe|Le jury nomme MIR et le titre exact; bibliographie IRD documente explicitement les deux volumes traduits du russe. Aucun tome, date ou ISBN choisi.|
|1250 Kolmogorov/Fomine|Traduction française du russe|Titre et date Mir 1974 déjà établis; bibliothèque de Ziguinchor explicite la langue source et Michel Dragnev.|
|673/674 Gantmacher volumes 1/2|Traduction française du russe|Source jury distingue les deux volumes Dunod et leurs stocks; éditeur de facsimilé et recension contemporaine documentent traduction originale.|
|1226 Gantmacher volume 1|Traduction française du russe|Lyon titre précis Théorie générale, traduction commune au Dunod 1966 et au facsimilé Gabay. Aucune date ou maison d’édition assignée.|
|2701/2702 Gantmacher volumes 1/2|Traduction française du russe|Rennes D63/D64 exact Dunod et volumes, date 1966 déjà établie; éditeur et recherche académique explicites.|
|1367 Ross|Traduction française de l’anglais|Sources deux titres exacts, bibliothèques et éditeur documentent l’anglais comme langue d’origine pour éditions 1987, 2002 et 2014. Aucun ordinal choisi.|
|1777 Szpirglas|2009, 1re édition|Naereen indique le titre complet distinctif des 400 tests et exercices; BnF et catalogue universitaire première édition 20 août 2009, auteur et autres établissements concordants. Titres remaniés Cassini distincts.|

1308 demeure indéterminé : la seule source Lyon donne Roos, non Ross. Les dates des traductions à plusieurs manifestations demeurent indéterminées; les qualificatifs renvoient à la langue du texte source, sans inférer un ordinal. Dix ISBN examinés indépendamment par l’agent principal n’obtiennent pas de mention d’édition non ambiguë. Aucune modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés.

## Contrôles

3288 clés de revue stables, 2725 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 460 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/413_generation.txt` et `413_queue_check.txt`. SQL réversible prévisualisation, refus explicites, application, annulation et réapplication. Toutes les notices de ce lot ont ISBN NULL; le test négatif modifie volontairement cet état sur la véritable notice cible 1250 (ISBN NULL vers une chaîne de test), et doit être refusé. Mutation négative d’éditeur non identique à la valeur actuelle. Le journal d’exécution résume les résultats effectivement observés. Publication/déploiement et leur vérification à la charge de l’agent principal.

Validation PostgreSQL 17.12 réussie (`logs/metadata/413_metadata_test.txt`) : six refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante.
