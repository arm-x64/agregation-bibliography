# Checkpoint 416 — indications d’édition vérifiées

Base : catalogue 415, commit final `029c8d00697fc616ba1b64873a4c4545b6b51b62`. Six indications d’édition, exclusivement dans des champs NULL. Totaux **1 261 années, 582 éditions, 796 ISBN**. Les dates et les identifiants incertains ne sont pas complétés.

Le nouveau filtre `scripts/review/screen_416_reprints.py` vérifie les titres, auteurs, éditeurs et notes de catalogue recelant une traduction ou une réimpression; dix lignes de sortie (certaines notes multilignes) dans `logs/metadata/416_reprint_candidates.txt`. Recherche complémentaire sur la chronologie des traductions Quarteroni/Sacco/Saleri et Bakhvalov, et corroboration indépendante de l’agent principal sur les notices ISBN exact.

| Notice | Indication vérifiée |
|---|---|
|320 Quarteroni/Sacco/Saleri|Édition revue et augmentée, traduite de l’italien : titre complet distinct de l’ancien titre, national tunisien, Sétif et Springer.|
|487 Bakhvalov|Traduction française du russe : source MIR; Biskra1976 et Mostaganem corroborent sans ordinal.|
|852 Quarteroni/Sacco/Saleri|Traduction française de l’italien : les deux titres français plausibles ont cette langue d’origine; aucune affectation des deux exemplaires.|
|538 Brézis|1re édition : ISBN Masson1983, national, review Publimath, catalogue SISSA explicite.|
|557 Cartan|Nouveau tirage 2007 : exact ISBN Hermann et mention institutionnelle, national confirme publication et tirage ultérieur. Ne désigne pas le tirage matériel de chaque exemplaire.|
|1446 Brézis|Nouvelle édition (1999) : ISBN Dunod1999 documenté, sans imposer l’ordinal à une nouvelle présentation ultérieure.|

Les preuves et réserves individualisées sont enregistrées dans `data/review/date-edition-decisions-416.csv` et `data/review/date-edition-review-416.tsv`. L’ancien titre 133 avec 2000/2001 reste en HOLD_EDITION. 320 reste sans date (papier2007, numérique2008), 852 sans date (titre abrégé et éditions différentes). Aucun champ ISBN, titre, auteur, éditeur, volume, sujet, citation ou stock modifié. Les 64 sujets NULL restent inchangés. La file conserve toutes ses 3288 clés : 2694 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION, 491 ajouts cumulés.

## Vérification

Le SQL réversible protège l’identité et les données non ciblées; le test négatif vise la notice ISBN connue 538. PostgreSQL 17.12 restauré dans un cluster isolé : aperçu, six refus attendus, application, annulation et rejeu réussis, 21 empreintes hors notices, 23 empreintes après annulation, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle. Le journal `logs/metadata/416_metadata_test.txt` se termine par « all standalone validations passed », exit 0. Empreintes du CSV et de la file dans `logs/metadata/416_queue_check.txt`, empreinte canonique dans `logs/metadata/416_generation.txt`. Aucun export, aucune publication distante, ni déploiement par cet agent.
