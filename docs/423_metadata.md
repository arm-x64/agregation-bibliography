# Checkpoint 423 — mentions d’édition françaises

Base : catalogue 422, commit final `da88d78d06feb7b35bd95fca4b8e6e951d333117`. Trois mentions d'édition exclusivement renseignées dans des champs NULL. Totaux **1 264 années, 619 éditions, 796 ISBN**.

Le filtre reproductible `scripts/review/screen_423_french.py` reprend la cohorte des 510 champs d’édition sans ISBN recensée en 421, et exclut les champs déjà renseignés ou recensés dans les registres de revue. Il reste 470 pistes de présélection, consignées dans `logs/metadata/423_french_candidates.txt`. Seules des preuves effectivement vérifiées permettent une attribution, sans inférer une première édition du seul millésime.

- 1593 et 3006 : Marc Briane et Gilles Pagès, Vuibert, 2012. La citation originale Coindesmaths ligne 7 donne précisément auteurs, titre, éditeur et année. La citation Lamboley ligne 16, entrée BP12 p. 535 de la bibliographie PDF, donne également le titre Analyse : Théorie de l’intégration, Vuibert 2012. Les catalogues universitaires de Ziguinchor et Chlef identifient l'édition de 2012 comme cinquième édition augmentée; USTO distingue la quatrième édition de 2009. Le libellé est invariant pour les deux références datées; aucun ISBN ni fusion des deux notices, aucun choix de support.
- 1839 : Jacques Sakarovitch, Éléments de théorie des automates, titre français exact dans les trois sources originales Agreg-maths, Dadoun et Naereen. L'année 2003 et l'éditeur Vuibert déjà validés concordent avec la première édition française explicitement identifiée dans la préface de l'auteur à la traduction anglaise et dans la référence académique EPITA. Cet ordinal ne concerne pas la traduction anglaise. L'ISBN bibliographique déjà affecté à la notice 898 n’est pas recopié.

Les vérifications ciblées des notices 1679, 1773, 1871, 1943, 1955, 1992 et 2171 n'ont pas fourni d’ordinal explicite fiable pour la manifestation citée, ou ont maintenu plusieurs éditions plausibles. Les références aux tomes Ramis 2390–2395 et Warusfel 2917–2920 ne permettent pas davantage de définir un ordinal de manifestation d'après une simple mention de titre ou un regroupement de série. L'agent principal a examiné 31 autres ISBN exacts, sans nouvelle mention nationale 205 fiable; les ambiguïtés 724, 810 et 2994 restent préservées.

Les références et décisions sont enregistrées dans `data/review/date-edition-decisions-423.csv` et `data/review/date-edition-review-423.tsv`. La file conserve 3288 clés : 2654 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 531 ajouts cumulés. Aucun changement de titre, d’auteur, d’éditeur, de volume, de sujet, d’année existante, d’ISBN, de citation, de stock ou de dépendance.

## Vérification

Aperçu, application, annulation et rejeu testés sur un cluster PostgreSQL 17.12 isolé (port 55541). Empreintes du CSV et de la file dans `logs/metadata/423_queue_check.txt` et empreinte canonique dans `logs/metadata/423_generation.txt`. Aucun export ni publication distante par cet agent.
