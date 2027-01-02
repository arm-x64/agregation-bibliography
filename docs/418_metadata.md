# Checkpoint 418 — éditions et traductions vérifiées

Base : catalogue 417, commit final `33013d0e9fe32b0b7c62e57dc6d62bf236bedb29`. Sept indications d’édition, exclusivement dans des champs NULL. Totaux **1 261 années, 598 éditions, 796 ISBN**.

Le filtre `scripts/review/screen_418_remaining_springer.py` reprend uniquement les notices sans ISBN et sans indication d’édition, dont l’éditeur ou la réserve ISBN mentionne Springer; les lignes déjà complétées en 417 sont automatiquement exclues. Liste intégrale dans `logs/metadata/418_remaining_springer.txt`. Sept dossiers ont des indications invariantes, étayées par les notices exactes des éditeurs et des catalogues nationaux ou institutionnels. Les supports et dates ne sont pas déduits de ces indications.

| Notice | Indication vérifiée |
|---|---|
|25 Berger|English translation of the French edition (1977) : les deux volumes Springer et les réimpressions corrigées traduisent le même original CEDIC/Nathan1977. Aucun ordinal ni volume attribué.|
|339 Rauch|1st edition : Springer explicite édition1 sur les trois supports, CiNii et bibliographie de l’auteur distinguent le titre AMS2012.|
|1431 Matoušek|1st edition : le tirage corrigé2008 est bien un deuxième tirage, et non une deuxième édition.|
|1432 Armstrong|1st edition : édition1 Springer, réimpression corrigée de l’original McGraw-Hill1979, confirmée par CiNii et bibliographie scientifique Sydney.|
|1864 Meier|Traduction française de l’allemand : mêmes titre et traducteur dans les éditions plausibles2002 et2005/06. Aucun ordinal français.|
|2864 Rio|1re édition : édition française exacte avant la version anglaise augmentée2017; date1999/2000 non résolue.|
|3184 Athreya/Ney|1st edition : Springer édition1, réimpression Dover2004 non abrégée de l’original1972 selon national et référence scientifique.|

Les preuves et réserves individualisées sont enregistrées dans `data/review/date-edition-decisions-418.csv` et `data/review/date-edition-review-418.tsv`. Bender/Orszag 497/2578 reste réservé (McGraw-Hill1978, paperback1981 qualifié de nouvelle édition dans une notice, pas de preuve d’identité textuelle). La cohorte Masson et autres éditeurs de l’agent principal n’a fourni aucun ordinal supplémentaire. Aucun champ ISBN, titre, auteur, éditeur, volume, sujet, citation ou stock modifié. Les 64 sujets NULL restent inchangés. La file conserve toutes ses 3288 clés : 2678 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION, 507 ajouts cumulés.

## Vérification

Le SQL réversible protège l’identité et les données non ciblées; le test négatif vise la notice 25, dont l’ISBN NULL devient une valeur de test non concordante (aucune notice du lot n’a d’ISBN). Les contrôles sont exécutés dans PostgreSQL 17.12 restauré en cluster isolé. Empreintes du CSV et de la file dans `logs/metadata/418_queue_check.txt`, empreinte canonique dans `logs/metadata/418_generation.txt`. Aucun export, aucune publication distante, ni déploiement par cet agent.

Validation PostgreSQL 17.12 réussie : aperçu, six refus attendus, application, annulation et rejeu, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle. Le journal `logs/metadata/418_metadata_test.txt` se termine par « all standalone validations passed », exit 0. Le filtre a produit 51 lignes.
