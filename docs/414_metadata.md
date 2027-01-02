# Checkpoint 414 — indications d’édition vérifiées

Base : catalogue 413, commit final `acc515c8318c53e36ff587c4d05df13fbf10c34e`. Revue en copie isolée sans modification distante. Quinze notices existantes et quinze indications d’édition sans écraser une valeur ni attribuer d’ISBN ou d’année. Le catalogue atteint **1 261 années, 566 éditions et 796 ISBN**.

Le filtre `scripts/review/screen_414_new.py` a identifié 328 notices sans année ni ISBN après exclusion des cas déjà étudiés; le filtre linguistique complémentaire `scripts/review/screen_414_translations.py` a identifié 102 champs d’édition à vérifier, dont des titres français et non-traductions. Il s’agit de pistes, pas de manifestations identifiées. Les résultats sont dans `logs/metadata/414_new_candidates.txt` et `414_translation_candidates.txt`. Les quinze décisions de champ sourcées sont consignées dans `data/review/date-edition-decisions-414.csv`; les incertitudes conservées dans `data/review/date-edition-review-414.tsv`. Les citations originales restent intactes.

| Notice | Ajout | Justification |
|---|---|---|
|478/479 Arnold|Traduction française du russe|Titres distincts MIR et plusieurs dates, même langue source explicitement attestée et traducteur Embarek.|
|787, 2796, 2797 MacLane/Birkhoff|Traduction française de l’anglais|Sources distinguent les volumes Gauthier-Villars; Gabay documente les anciennes traductions par Jean Weil; Persée et institutions corroborent. Aucun stock ni date attribués.|
|899 Saks/Zygmund|Traduction de la 2e édition anglaise augmentée (1965)|Bibliographie scientifique de Zygmund précise la chaîne polonais1938, anglais1952/1965 et français Masson1970. Institution confirme titre et langue source.|
|1378 Graham/Knuth/Patashnik|Traduction de la 2e édition anglaise|Knuth classe explicitement la traduction Alain Denise sous la deuxième édition anglaise de 1994; 1997/98 et réimpression 2003 ne permettent pas de sélectionner une date.|
|1383 Halmos|Traduction française de l’anglais|Gabay et ENP identifient le texte source Naive Set Theory; date et impression française indéterminées.|
|1292 Prasolov|Traduction de l’édition anglaise de 1994|Lyon titre précis, Cassini seul titre français identifié; national et institution attestent traduction Kouris depuis le texte anglais.|
|1396 Makarov et al.|Traduction française du russe|Animathor titre et quatre auteurs, Cassini/PubliMath et bibliothèque attestent la langue source.|
|234/2559 Artin|Traduction de l’édition anglaise de 1957|Titre français exact, publication Gauthier-Villars et facsimilé Gabay même traduction Lazard.|
|1138 Aigner/Ziegler|Traduction française de l’anglais|Lyon titre complet identifiable malgré graphie Aignier; éditions françaises 2002/06/13 traduisent des éditions anglaises différentes, aucun ordinal choisi.|
|1817 Wack et al.|1re édition|ISBN exact existant, éditeur explicite première édition et bibliographie auteur.|
|2493 Rombaldi|1re édition|Liste officielle De Boeck ligne111 exact ISBN, titre et date 2017, édition1.|

Les dates et ISBN des traductions à plusieurs manifestations demeurent indéterminés; les qualificatifs renvoient à la langue ou l’édition du texte source, sans inférer un ordinal français. 2218 et1944 conservent leurs réserves : ISBN/titre d’une version différente, aucune copie de mention d’édition. Aucune modification des titres, auteurs, sujets, éditeurs, volumes, stocks, citations, relations ou ISBN; les 64 sujets NULL restent inchangés.

## Contrôles

3288 clés de revue stables, 2710 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 475 ajouts cumulés. Générateur et vérificateur de file autonomes; empreintes dans `logs/metadata/414_generation.txt` et `414_queue_check.txt`. SQL réversible prévisualisation, refus explicites, application, annulation et réapplication. Le test négatif modifie volontairement l’ISBN de la notice 1817 et doit être refusé. Mutation négative d’éditeur non identique à la valeur actuelle. Le journal d’exécution résume les résultats effectivement observés. Publication/déploiement et leur vérification à la charge de l’agent principal.

Validation PostgreSQL 17.12 réussie (`logs/metadata/414_metadata_test.txt`) : six refus attendus, 21 empreintes hors tables de notices protégées, 23 empreintes concordantes après annulation, rejeu identique; 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; aucune modification distante.
