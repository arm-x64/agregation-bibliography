# Checkpoint 424 — tirages et éditions françaises

Base : catalogue 423, commit final `4b1243518864e29bcd4c41b9d33da7b16839c041`.

Le filtre `scripts/review/screen_424_french.py` reprend la cohorte française de 421 et exclut les décisions antérieures et les champs désormais renseignés. Les 460 champs restants constituent une présélection; aucune attribution générale n'en est déduite.

- 1594, Brézis : la référence Coindesmaths ligne 8 indique H. Brézis, Analyse fonctionnelle, Masson, 1987. Finna, bibliothèque Jyväskylä Jykdok 286695, identifie le texte Masson 1987, ISBN 2225771987, et donne explicitement le deuxième tirage. CiNii BA10486751 indique 1987, copyright 1983; USTO confirme le même titre et la date. Ajout du libellé de tirage seulement, sans ordinal d'édition ni transfert d'ISBN.
- 1600, Ciarlet : Coindesmaths ligne 14, auteur, titre abrégé, Masson, 1988. Les catalogues mathématiques de Bordeaux, ENSMA et Mostaganem identifient la manifestation de 1988 et son troisième tirage, avec mise à jour de la bibliographie explicitée par Bordeaux et Mostaganem. La mention décrit le tirage et ne signifie pas troisième édition; aucun transfert d'ISBN de 581.
- 2418, Chambert-Loir, Fermigier et Maillot : la référence originale NewMegaMaths ligne 40 désigne précisément Analyse 1, Masson 1997, ainsi que les trois auteurs. La bibliographie du coauteur et deux catalogues universitaires convergent pour identifier le volume de seconde édition revue et corrigée. Aucun transfert d'ISBN de 569.

Les réserves sur le Serre 1630, Avez 1963, Neveu 829, Comtet 1183/1184/1362 et Choquet-Bruhat 2337 sont maintenues. La seule date du premier ouvrage connu n’autorise pas à inférer l’ordinal. Les décisions et réserves individualisées sont consignées dans `data/review/date-edition-decisions-424.csv` et `data/review/date-edition-review-424.tsv`. Aucun changement d’une valeur existante, de titre, d’auteur, de sujet, de volume, de citation, de stock, d’ISBN ou de dépendance.

## Vérification

Trois mentions renseignées, aucune année et aucun ISBN ajouté. Totaux **1 264 années, 622 éditions, 796 ISBN**. La file conserve ses 3288 clés : 2651 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 534 ajouts cumulés. La cohorte complémentaire indépendante de 31 ISBN Ellipses n'a fourni aucun ordinal national supplémentaire; une requête 404, les anciennes réserves sont conservées.

Aperçu, application, annulation et rejeu testés sur un cluster PostgreSQL 17.12 isolé (port 55542). Empreintes du CSV et de la file dans `logs/metadata/424_queue_check.txt` et canonique dans `logs/metadata/424_generation.txt`. Aucune publication distante par cet agent.
