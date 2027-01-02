# Checkpoint 411 — année et indications d’édition vérifiées

Base : catalogue 410, commit final `32a8e78269d0065107bf10abfb2f9266d7900e2f`. Revue en copie isolée sans modification distante. Huit notices existantes, une année et huit indications d’édition sans écraser une valeur ni attribuer d’ISBN. Le catalogue atteint **1 258 années, 535 éditions et 796 ISBN**.

Le filtre `scripts/review/screen_411_new.py` a identifié 348 notices sans année ni ISBN après exclusion des cas déjà étudiés : il s’agit de pistes, pas de manifestations identifiées. Les résultats sont dans `logs/metadata/411_new_candidates.txt`. Les neuf décisions de champ sourcées sont consignées dans `data/review/date-edition-decisions-411.csv`; les incertitudes conservées dans `data/review/date-edition-review-411.tsv`. Les citations originales restent intactes.

| Notice | Ajout | Justification |
|---|---|---|
|2653 Dembo/Zeitouni|1998, 2nd edition|Archive Rennes 2007 physique et Springer explicite; première Jones & Bartlett 1993 et broché corrigé 2009 exclus. Aucun transfert de l’ISBN d’une autre notice.|
|2848 Pólya/Szegő volume 1|Revised and enlarged translation of the 4th German edition (1970)|Source précise volume anglais et Springer; BnF et NDL établissent la même traduction pour les tirages différents.|
|2849 Pólya/Szegő volume 2|Même qualificatif de traduction|BnF regroupe explicitement les deux volumes anglais; Springer et MAA confirment l’identité de traduction.|
|3116 Greenberg/Harper|1st edition|Éditeur explicite la première édition de ce titre à deux auteurs; la révision porte sur un ouvrage antérieur de Greenberg seul. Plusieurs reliures et dates restent indéterminées.|
|1374 Courant/Robbins|Traduction française de l’anglais avec notes d’Ian Stewart|Source Animathor nomme exactement les traductrices; éditions françaises 2015 et 2018 partagent la traduction et notes. Aucun ordinal anglais ou français inféré.|
|949 Wilf|2nd edition|Source jury 2026 précise A.K. Peters; auteur et éditeur établissent deuxième édition pour les formats distincts de cet éditeur.|
|9 Apéry/Jouanolou|1re édition|Distributeur de l’éditeur identifie explicitement la première édition et l’EAN papier existant; Sudoc et Hermann concordants.|
|940 Wagschal|1re édition|Distributeur explicite la première édition et l’EAN papier existant, Sudoc exact. |

2070 reste indéterminé : le blog de mai 2018 mentionne Ulmer et le domaine des groupes, sans titre exact. Les années des autres notices sans nouvel indice discriminant demeurent NULL. Les qualificatifs de traduction renvoient à une édition source ou à la composition de la version, sans inférer un ordinal de traduction. Aucune modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés.

## Contrôles

3288 clés de revue stables, 2744 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 441 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/411_generation.txt` et `411_queue_check.txt`. SQL réversible prévisualisation, refus explicites, application, annulation et réapplication. Le test négatif modifie volontairement l’ISBN de la notice 9 dans une transaction qui doit être refusée. Le journal d’exécution résume les résultats effectivement observés. Publication/déploiement et leur vérification à la charge de l’agent principal.

Validation PostgreSQL 17.12 réussie (`logs/metadata/411_metadata_test.txt`) : six refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante.
