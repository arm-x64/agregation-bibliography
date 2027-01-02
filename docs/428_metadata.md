# Checkpoint 428 — éditions, traductions et présentations

Base : catalogue 427, commit final `2326a0faf54962af7637aaf589560d3956cd51f7`. Le nouveau filtre `screen_428_dated.py` examine les champs d’édition encore vides pour les 291 notices sans ISBN dont l’année est déjà renseignée, après exclusion des décisions individuelles précédentes. Ces lignes constituent une présélection seulement.

- 311 : Jacod/Protter, L’essentiel en théorie des probabilités, Cassini 2003. Le coauteur identifie expressément la version française comme traduction de la deuxième édition anglaise; le champ 454 de la notice nationale concorde. Le titre français distinctif et les deux auteurs de l’unique référence originale convergent. Aucun ordinal français ni ISBN transféré de 733.
- 3096 : la référence Scribd originale, ligne 9, nomme Atiyah et MacDonald, Addison-Wesley 1969. L’éditeur successeur identifie expressément le texte de 1969 comme première édition; BnF et une recension de 1970 concordent pour l'original. La mention du broché de 1994 dans la bibliographie ne permet pas de choisir le support, mais ne constitue pas un ordinal d'édition différent. Aucun ISBN ou année modifié.
- 3107 : la référence originale Scribd ligne 20 nomme expressément Audin, Géométrie, Belin, 1998. La bibliographie de l'auteure distingue le texte Belin/Espaces34 de 1998, la traduction anglaise et la seconde édition française EDP. L'entretien et le catalogue Springer confirment l'identification de l'original français. Libellé de version originale française, non un ordinal déduit.
- 2425 : Donato Dunod 2000, ISBN exact existant, titre/année confirmés par NewMegaMaths ligne 47. Le champ 205 Sudoc donne le nouveau tirage corrigé, distinct du tirage ultérieur de 2002.
- 2631 : Cori/Lascar tome 2, sous-titre complet et éditeur Dunod dans Rennes A101. La notice nationale de l'ISBN existant et de l'édition de 2003 identifie expressément la réédition de l'édition originale Masson 1993.
- 3035 : Laamri Dunod 2007, référence Lamboley ligne 45 explicitement datée, ISBN existant. Le champ 305 de la notice nationale identifie la nouvelle présentation de l'ouvrage initial de 2001.

Les références physiques originales de 483, 494, 575 et 688 sont non datées ou d'édition non spécifiée; les dates normalisées ne suffisent pas à individualiser ces stocks. Les réserves explicites précédentes sur 591 et 2633 demeurent; la chronologie de l'éditeur ne permet pas d'attribuer une manifestation à des exemplaires non individualisés. 485 et 3095 restent également en attente faute de nouveau discriminant. Les raisons et preuves sont conservées dans les deux tables de revue 428.

Six mentions d'édition exclusivement ajoutées dans des champs NULL. Totaux **1 265 années, 638 éditions, 796 ISBN**. La file conserve 3288 clés : 2634 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 551 ajouts cumulés. Aucun changement de titre, d’auteur, de sujet, de volume, de citation, de stock, d’ISBN, de date existante ou de dépendance. La cohorte complémentaire indépendante de 32 recherches nationales a fourni une nouvelle mention 205 et deux mentions 305 exactes.

## Vérification

Aperçu, application, annulation et rejeu testés sur un cluster PostgreSQL 17.12 isolé (port 55546). Empreintes du CSV et de la file dans `logs/metadata/428_queue_check.txt` et canonique dans `logs/metadata/428_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/428_metadata_test.txt`, exit 0.
