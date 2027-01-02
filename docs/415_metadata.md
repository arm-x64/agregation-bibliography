# Checkpoint 415 — indications d’édition vérifiées

Base : catalogue 414, commit final `d09dfcf4e1c8e3bfa4757a59f7739d747af47064`. Revue en copie isolée sans modification distante. Dix notices existantes et dix indications d’édition sans écraser une valeur ni attribuer d’ISBN ou d’année. Le catalogue atteint **1 261 années, 576 éditions et 796 ISBN**.

Le filtre `scripts/review/screen_415_new.py` a identifié 328 notices sans année ni ISBN après exclusion des cas déjà étudiés; le filtre linguistique complémentaire `scripts/review/screen_415_translations.py` a identifié 89 champs d’édition à vérifier. Il s’agit de pistes, pas de manifestations identifiées. Les résultats sont dans `logs/metadata/415_new_candidates.txt` et `415_translation_candidates.txt`. Les dix décisions sourcées sont consignées dans `data/review/date-edition-decisions-415.csv`; les incertitudes conservées dans `data/review/date-edition-review-415.tsv`. Les citations originales restent intactes.

| Notice | Ajout | Justification |
|---|---|---|
|563 Castleman|Nouvelle édition|Déclaration publique de l’auteur distingue la nouvelle édition 1996 de celle1979; ISBN exact confirmé par catalogue et note de l’auteur. Aucun ordinal inféré.|
|1255/1256 Lang|Traduction de la 2e édition anglaise|Source Lyon distingue les tomes1/2; bibliothèques et national identifient le texte anglais source de l’unique traduction autorisée.|
|1404 Arnold|Traduction française du russe|Texte original Animathor explicite traduction de Djilali Embarek; bibliographie universitaire corrobore.|
|2181 Gantmacher|Traduction française du russe|Titre original Thiéry exact; éditions Dunod et facsimilé Gabay préservent la même traduction. Aucun choix de tome.|
|956 Young/Gregory|Reprint|Source jury Dover, année1988 déjà établie; national identifie les deux volumes comme réimpressions.|
|2544 Andrews|Réimpression Dover de l’édition Saunders (1971)|Source Rennes précise Dover, national et éditeur documentent réimpression 1994.|
|2843 Pedoe|Réimpression Dover de l’édition de 1970|Source Rennes précise Dover et titre de réimpression distinct du titre Cambridge de1970; national et bibliothèque concordent.|
|2926 Yale|Réimpression Dover de l’édition Holden-Day (1968)|Dover1988 et Dover Phoenix2004, deux ISBN possibles; même édition source attestée. Date conservée NULL.|
|1476 Arnaudiès/Fraysse|Tirage de 1991 de l’édition de 1988|Source Barrier titre tome2 Dunod explicitement1991; national exact ISBN, champ305 cite le tirage1991, éditeur confirme. Aucun ordinal inféré.|

Les dates et ISBN des traductions à plusieurs manifestations demeurent indéterminés; les qualificatifs renvoient à la langue ou l’édition du texte source, sans inférer un ordinal français. 2178 conserve sa mention existante de traduction et l’année indéterminée; 2992 conserve sa réserve sur les tirages. Aucune modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés.

## Contrôles

3288 clés de revue stables, 2700 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 485 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/415_generation.txt` et `415_queue_check.txt`. SQL réversible prévisualisation, refus explicites, application, annulation et réapplication. Le test négatif modifie volontairement l’ISBN de la notice 563 et doit être refusé. Mutation négative d’éditeur non identique à la valeur actuelle. Le journal d’exécution résume les résultats effectivement observés. Publication/déploiement et leur vérification à la charge de l’agent principal.

Validation PostgreSQL 17.12 réussie (`logs/metadata/415_metadata_test.txt`) : six refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante.
