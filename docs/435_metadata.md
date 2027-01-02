# Checkpoint 435 — éditions documentées

Base : catalogue 434, commit final `de76559502094b189cae778f7642a90a8377fb15`. Le criblage distinct `screen_435_dated.py` conserve 211 notices sans ISBN, année renseignée et édition à revoir, en excluant les revues individuelles précédentes.

- 1428 : Gramain, Topologie des surfaces. Les citations originales Animathor/Scribd nomment le titre français exact. La bibliographie CNRS et le catalogue ENSMA documentent PUF 1971; des références universitaires identifient la traduction anglaise de 1984. Aucun ordinal ni ISBN.
- 1868 : Abiteboul et Dowek, Le temps des algorithmes. Citation Naereen exacte; la bibliographie de l'auteur indique expressément la traduction anglaise, et l'ENS atteste la publication française en 2017. Le libellé porte uniquement sur la version originale française, sans modification de date.
- 1555 : Flajolet et Sedgewick, Analytic Combinatorics. Dadoun cite les deux auteurs et le titre complet; la page officielle des auteurs identifie l'édition de janvier 2009, avec version électronique identique de juin 2009. Le libellé ne choisit pas le support, le tirage ni un ordinal.
- 531, 2594 : Bourbaki, Topologie générale V–X; 533, 2596 : Fonctions d'une variable réelle I–III; 2595 : Fonctions I–VII; 534, 2597 : Intégration I–IV. Les références jury 2026 et Rennes A64–67 nomment les fascicules séparément. La bibliographie officielle de Bourbaki, les notices Springer, CiNii, BnF et l'archive historique documentent les originaux français et traductions; le seul qualificatif invariant est la version française du texte original. Les volumes, exemplaires, ISBN et dates ne sont pas redistribués.
- 911, 3171 : Schwartz, Méthodes mathématiques pour les sciences physiques. Références originales jury et Scribd; bibliographie SIAM et UBC distinguent l'ouvrage original français et la traduction anglaise. Les années concurrentes ne sont pas départagées.
- 2119 : Audin, Conseils aux auteurs de textes mathématiques. Le PDF actuel affiche octobre 1997 mais son SHA diffère de celui de la ressource liée d'origine (audit 070). Aucun libellé de version nouveau n'est attribué; année existante intacte.

Douze champs édition NULL renseignés, aucune année ni ISBN changé. Totaux **1268 années, 685 éditions, 796 ISBN**. La file conserve les 3288 clés : 2587 A_REVOIR, 55 HOLD_DATE, 45 HOLD_EDITION et 601 ajouts cumulés. Aucun changement de titre, d'auteur, de sujet, de volume, de citation, de stock, de date existante, d'ISBN ou de dépendance.

## Vérification

Aperçu, application, annulation et rejeu : procédure isolée PostgreSQL 17.12 port 55553. Empreintes du CSV et de la file dans `logs/metadata/435_queue_check.txt` et canonique dans `logs/metadata/435_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/435_metadata_test.txt`, exit 0.
