# Checkpoint 412 — années et indications d’édition vérifiées

Base : catalogue 411, commit final `ddb0faf92fe3703dbc05aead4371eb912757acc0`. Revue en copie isolée sans modification distante. Neuf notices existantes, deux années et sept indications d’édition sans écraser une valeur ni attribuer d’ISBN. Le catalogue atteint **1 260 années, 542 éditions et 796 ISBN**.

Le filtre `scripts/review/screen_412_new.py` a identifié 341 notices sans année ni ISBN après exclusion des cas déjà étudiés : il s’agit de pistes, pas de manifestations identifiées. Les résultats sont dans `logs/metadata/412_new_candidates.txt`. Les neuf décisions de champ sourcées sont consignées dans `data/review/date-edition-decisions-412.csv`; les incertitudes conservées dans `data/review/date-edition-review-412.tsv`. Les citations originales restent intactes.

| Notice | Ajout | Justification |
|---|---|---|
|388 Naudin/Quitté|1992|Titre et deux auteurs originaux vérifiés; catalogue national collectif espagnol et universités concordants, aucune édition datée concurrente trouvée.|
|445 Aebischer|2011|Jury 2026 papier, titre précis Vuibert et même ISBN cité en 2020; établissements et métadonnées éditeur concordants. Aucun transfert ISBN.|
|644 Faddeev/Sominskii|Traduction française du russe|MIR titre et deux auteurs exacts; notices papier 1972/73 attestent langue source russe.|
|745 Kostrikin|Traduction française du russe|MIR 1977 et 1981 portent le même qualificatif; aucune date ou édition ordinale choisie.|
|2557 Arnold|Traduction française du russe|Rennes MIR titre exact; 1974 et 1988, bibliographie universitaire explicite et catalogue.|
|786 MacLane/Birkhoff|Traduction française de l’anglais|Jury Gauthier-Villars et volumes explicitement nommés; Gabay documente les traductions originales et catalogue 1983 confirme même traducteur.|
|151 Rudin|Traduction française de l’anglais|Titre français et auteur dans original; notices nationales 1995 et 2006 même traduction Auliac.|
|1312 Rudin|Traduction française de l’anglais|Sources multiples titre exact, Animathor nomme explicitement Auliac traducteur de l’anglais.|
|898 Sakarovitch|1re édition|ISBN Vuibert 2003 exact Sudoc, préface de l'auteur publiée en anglais et bibliographie scientifique explicites pour première édition française.|

150 demeure indéterminé (orthographe Rduin et source générique), 421 deux versions concurrentes et auteur incomplet; les années des traductions à plusieurs manifestations demeurent NULL. Les qualificatifs de traduction renvoient à la langue du texte source, sans inférer un ordinal. Aucune modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés.

## Contrôles

3288 clés de revue stables, 2735 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 450 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/412_generation.txt` et `412_queue_check.txt`. SQL réversible prévisualisation, refus explicites, application, annulation et réapplication. Le test négatif modifie volontairement l’ISBN de la notice 898 dans une transaction qui doit être refusée. Le journal d’exécution résume les résultats effectivement observés. Publication/déploiement et leur vérification à la charge de l’agent principal.

Validation PostgreSQL 17.12 réussie (`logs/metadata/412_metadata_test.txt`) : six refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante. Le premier test a échoué parce que la mutation négative d’éditeur était une identité (898 est déjà Vuibert). La fixture corrigée ajoute un suffixe à la valeur existante; aucun changement au lot ni aux gardes. Les artefacts et sortie du premier essai ont été conservés dans `logs/metadata/412_*_failed.txt`.
