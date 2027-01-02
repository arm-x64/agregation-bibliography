# Checkpoint 436 — éditions documentées

Base : catalogue 435, commit final `0b345cadffdf25c18841569e77b0412c84fe7829`. Le criblage distinct `screen_436_dated.py` conserve 207 notices sans ISBN, année renseignée et édition à revoir, en excluant les revues individuelles précédentes.

- 914 : Denis Serre, Les matrices : théorie et pratique. Le jury 2026 cite le titre et Dunod; Springer identifie explicitement la traduction anglaise du texte français Dunod 2001. Seule la version de langue originale est indiquée.
- 687 : Roger Godement, Cours d'algèbre. Les sources jury, NewMegaMaths et Rennes donnent le titre français, Hermann; deux bibliothèques et la BnF distinguent la traduction anglaise de 1968. Aucun ordinal choisi en raison des éditions concurrentes.
- 512 : Berger et Gostiaux, Géométrie différentielle. Sources jury et Rennes identifient le titre français Armand Colin. Le livre ultérieur Springer distingue expressément le texte initial de 1972 de sa version augmentée, tandis que USTO et IUCAT documentent l'ouvrage français 1972. Seule la version originale française est qualifiée; pas d'ordinal ni de tirage attribué aux deux exemplaires.
- 170 et 921 : Tenenbaum, Introduction à la théorie analytique et probabiliste des nombres. Les références françaises exactes et la bibliographie de l'auteur, ainsi que le copyright Cambridge, distinguent le texte original français de sa traduction anglaise.
- 1254 et 2765 : Lafontaine, Introduction aux variétés différentielles. Références françaises exactes, dont Rennes PUG; l'éditeur universitaire UGA identifie la traduction anglaise de l'ouvrage français.
- 1177 : Ciarlet, Introduction à l'analyse numérique matricielle et à l'optimisation. Références Lyon et Naereen concordantes; Cambridge, CiNii et la page universitaire de l'auteur confirment l'original français.
- 1241 : Hardy et Wright, Introduction à la théorie des nombres. Le HTML conservé Animathor nomme explicitement le traducteur François Sauvageot; Publimath et la médiathèque de La Rochelle documentent la traduction française de la cinquième édition anglaise. Aucun ordinal de l'édition française ni support déduit.

Les réserves sur Bender/Orszag (1978 et 1981) et Warusfel (1971 et réédition numérique) sont conservées dans la revue individuelle.

Neuf champs édition NULL renseignés, aucune année ni ISBN changé. Totaux **1268 années, 694 éditions, 796 ISBN**. La file conserve les 3288 clés : 2578 A_REVOIR, 55 HOLD_DATE, 45 HOLD_EDITION et 610 ajouts cumulés. Aucun changement de titre, d'auteur, de sujet, de volume, de citation, de stock, de date existante, d'ISBN ou de dépendance.

## Vérification

Aperçu, application, annulation et rejeu : procédure isolée PostgreSQL 17.12 port 55554. Empreintes du CSV et de la file dans `logs/metadata/436_queue_check.txt` et canonique dans `logs/metadata/436_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/436_metadata_test.txt`, exit 0.
