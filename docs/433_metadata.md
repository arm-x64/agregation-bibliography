# Checkpoint 433 — éditions documentées

Base : catalogue 432, commit final `1a1f0501f9050ba326b51d6e22cdab1764f45866`. Le filtre `screen_433_dated.py` conserve 234 notices sans ISBN, année renseignée et édition à revoir, après exclusion des revues individuelles.

- 1473 : Rombaldi, Mathématiques pour l'agrégation, Algèbre et géométrie. Les deux références Barrier nomment explicitement le titre, De Boeck et l'année 2017, et la liste de l'éditeur identifie expressément la première édition avec son ISBN déjà conservé en 2493. L'édition 2021 est distincte; pas de choix de support.
- 1996 et 1999 : Pruneau, 33 leçons d'algèbre et d'analyse, chacun cité séparément avec le titre complet, Cépaduès et 2025 dans les références les-livres. Les fiches éditeur et le dépôt national précédemment documentés confirment les publications 2025 de 360 pages; deux nouvelles fiches de l'éditeur identifient expressément les secondes éditions 2026, ISBN et étendues distincts (378 et 384 pages). Le libellé original de 2025 n'infère pas d'ordinal et ne transfère aucun ISBN des notices 1941/1942.
- 2661 : Dieudonné, Éléments d'analyse, Fondements de l'analyse moderne. Rennes D23 nomme expressément le titre et Gauthier-Villars; les catalogues ENSMA, Batna et Mostaganem et la bibliographie de 1968 convergent sur la traduction française de l'anglais. Ordinal, année et ISBN restent indéterminés.
- 873 : Riesz et Szőkefalvi-Nagy, Leçons d'analyse fonctionnelle, original français d'après la bibliographie historique des auteurs; notice OBNB de la traduction anglaise et réédition facsimilé du texte français. Aucun choix d'édition numérotée ou de tirage sur les deux exemplaires du jury 2026.
- 1170 : Cartan, Théorie élémentaire des fonctions analytiques d'une ou plusieurs variables complexes. Références Lyon et Animathor exactes; Hermann, KIT et la bibliographie historique documentent le texte original français et la traduction anglaise ultérieure. Aucun choix de tirage, d'année ou d'ISBN.

Treize autres réserves de la revue sont documentées individuellement dans `date-edition-review-433.tsv`, notamment Cottrell, Allaire, Risler/Boyer, Casti, Silvester, Ramis et Rouyer. Les preuves de dates ou de volumes sans ordinal n'établissent pas de nouveau libellé.

Six libellés ajoutés exclusivement dans des champs NULL. Totaux **1268 années, 665 éditions, 796 ISBN**. Les 3288 clés de revue restent présentes : 2607 A_REVOIR, 55 HOLD_DATE, 45 HOLD_EDITION et 581 ajouts cumulés. Aucun changement de titre, d’auteur, de sujet, de volume, de citation, de stock, d’ISBN, de date existante ou de dépendance. Trois décisions proviennent de la cohorte indépendante.

## Vérification

Aperçu, application, annulation et rejeu : procédure isolée PostgreSQL 17.12 port 55551. Empreintes du CSV et de la file dans `logs/metadata/433_queue_check.txt` et canonique dans `logs/metadata/433_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/433_metadata_test.txt`, exit 0.
