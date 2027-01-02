# Checkpoint 417 — éditions Springer vérifiées indépendamment du support

Base : catalogue 416, commit final `66f20654e4855bc2776bb7c29864651784bbe444`. Neuf indications d’édition, exclusivement dans des champs NULL. Totaux **1 261 années, 591 éditions, 796 ISBN**.

Le nouveau filtre `scripts/review/screen_417_springer.py` a identifié les notices sans indication d’édition et avec référence Springer dans l’éditeur ou la réserve ISBN. La liste intégrale est `logs/metadata/417_springer_candidates.txt`. Neuf titres exacts ont une indication explicite de première édition chez l’éditeur et des témoins indépendants sur les manifestations plausibles. Les tirages corrigés de la première édition ne sont pas assimilés à une deuxième édition. Les dates, supports et ISBN indéterminés restent réservés.

| Notice | Indication vérifiée |
|---|---|
|80 Fulton/Harris|1st edition : Springer édition1, CiNii distingue les tirages corrigés1996/1999 de l’original1991.|
|97 Hindry|1st English edition (translation from French) : édition1 anglaise, traduction de l’édition française2008, papier et PDF2011; année déjà renseignée.|
|187 Book/Otto|1st edition : Springer et national CiNii pour le texte original, auteur abrégé dans citation préservée.|
|516 Bhatia|1st edition : trois supports explicitement rattachés par Springer à une édition, CiNii confirme les deux ISBN papier.|
|1429 Francis|1st edition : catalogue institutionnel de l’original1987, SLUB deuxième tirage1988, Springer réimpression2007 explicitement édition1.|
|1430 Kinsey|1st edition : Springer et deux notices nationales, seconde impression corrigée1997 et non deuxième édition.|
|1434 Jänich|1st English edition (translation from German) : Springer et CiNii traduction de Silvio Levy; éditions allemandes numérotées séparément.|
|1561/1854 Goubault-Larrecq/Mackie|1st edition : citations Dadoun et Naereen exact titre, Springer/Kluwer édition1 et KAIST édition originale; plusieurs formats.|

Les preuves et réserves individualisées sont enregistrées dans `data/review/date-edition-decisions-417.csv` et `data/review/date-edition-review-417.tsv`. La cohorte indépendante de l’agent principal (839,950,951,1372,1059,961,959,2679) n’a fourni aucun ordinal supplémentaire. Aucun champ ISBN, titre, auteur, éditeur, volume, sujet, citation ou stock modifié. Les 64 sujets NULL restent inchangés. La file conserve toutes ses 3288 clés : 2685 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION, 500 ajouts cumulés.

## Vérification

Le SQL réversible protège l’identité et les données non ciblées; le test négatif vise la notice 80, dont l’ISBN NULL devient une valeur de test non concordante (aucune notice du lot n’a d’ISBN). Les contrôles sont exécutés dans PostgreSQL 17.12 restauré en cluster isolé. Empreintes du CSV et de la file dans `logs/metadata/417_queue_check.txt`, empreinte canonique dans `logs/metadata/417_generation.txt`. Aucun export, aucune publication distante, ni déploiement par cet agent.

Validation PostgreSQL 17.12 réussie : aperçu, six refus attendus, application, annulation et rejeu, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle. Le journal `logs/metadata/417_metadata_test.txt` se termine par « all standalone validations passed », exit 0. Le filtre a produit 67 lignes.
