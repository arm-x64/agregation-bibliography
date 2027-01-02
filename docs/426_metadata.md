# Checkpoint 426 — mentions d’édition des volumes FGN et deux ouvrages Ellipses

Base : catalogue 425, commit final `5cb04a1fac8d6c67c8381576166e1b54d7c5ce27`. La présélection française hors ISBN compte 430 champs, après exclusion des décisions individuelles antérieures. Le filtre et la liste sont conservés sans attribution automatique.

- 3018 : référence Lamboley originale, page 536, clé FGN07a, Francinou/Gianella/Nicolas Algèbre 1 Cassini 2007. Les références Lyon et Nouméa désignent le même tome. La notice institutionnelle exacte de Sétif donne 2007, deuxième édition revue et augmentée, corroborée par les bibliographies ENS Rennes et Letendre, et par les catalogues du même ISBN. Le millésime protégé ne change pas; le code bibliographique historique n'est attribué ni à 3018 ni à 1465.
- 2200 : référence FGN14 résolue auprès de la bibliographie intégrale originale Le Barbenchon, audit 072. Le catalogue officiel Cassini confirme la deuxième édition d'Analyse 3 et le code associé à la parution de 2014, documentés en audit 033; ne pas déduire une nouvelle date de tirage ni transférer l'ISBN de 1452.
- 2201 : FGN12, Analyse 4 Cassini 2012, original Le Barbenchon audit 072. Éditeur exact et bibliographie académique Letendre page 3 explicitement première édition du tome 4 de 2012, audit 041. Aucun ISBN transféré de 1451.
- 2204 : FGN13a, Algèbre 3 Cassini 2013, original Le Barbenchon audit 072. Éditeur exact explicitement deuxième édition, audit 042. Aucun ISBN transféré de 1610.
- 2217 : Garet/Kurtzmann, exact ISBN existant 9782729870409, 2011. Première édition corroborée par le catalogue Ellipses, la préface de l'auteur à la deuxième édition et la fiche distincte de cette édition 2019. Aucun changement de date ou d'ISBN.
- 2719 : Gourdon Algèbre M′, Ellipses 1994, ISBN10 existant 2729894322, exact Sudoc. Les deux références originales Rennes2007 et Scribd2005 précèdent la deuxième édition de 2008; deux bibliographies scientifiques de Kortchemski donnent explicitement première édition 1994. L’éditeur identifie séparément la deuxième édition. Ne modifier aucun autre champ.

2198 Analyse1 2003 reste non renseigné faute d’ordinal explicite dans la notice institutionnelle exacte; 2202 titre abrégé de 2018 ne départage pas série ancienne et nouvelle. 3061 Tonon et 3041 Matheron n’ont pas fourni de preuve exacte de version. Les mentions d'édition liées aux dates de Gonnord/Tosel, Debeaumarché et Perrin dans une bibliographie académique ne sont pas importées sans nouvelle corroboration indépendante.

Toutes les preuves et réserves individualisées sont consignées dans `data/review/date-edition-decisions-426.csv` et `data/review/date-edition-review-426.tsv`. Six mentions d'édition exclusivement ajoutées dans des champs NULL. Totaux **1 265 années, 628 éditions, 796 ISBN**. La file conserve 3288 clés : 2644 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 541 ajouts cumulés. Aucun changement d’une valeur existante, de titre, d’auteur, de sujet, de volume, de citation, de stock, d’ISBN ou de dépendance.

## Vérification

Aperçu, application, annulation et rejeu testés sur un cluster PostgreSQL 17.12 isolé (port 55544). Empreintes du CSV et de la file dans `logs/metadata/426_queue_check.txt` et canonique dans `logs/metadata/426_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/426_metadata_test.txt`, exit 0.
