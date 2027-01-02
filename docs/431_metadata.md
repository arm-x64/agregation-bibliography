# Checkpoint 431 — éditions documentées

Base : catalogue 430, manifeste `7a132550c770b108aad18d741bed6ea24cce7ffb`. Projection de staging vérifiée. Le filtre `screen_431_dated.py` conserve 257 notices sans ISBN, année renseignée et édition à revoir, après exclusion des revues individuelles.

- 1628 : Rouvière, Petit guide de calcul différentiel. La seule référence Coindesmaths nomme expressément Cassini 2015. L'éditeur précise la quatrième édition revue et corrigée; la chronologie de l'auteur indique cette même quatrième édition en 2014, et la diffusion 2015 porte le même ISBN déjà conservé en 1104. Pas de transfert ou de choix de tirage.
- 2212 : Stewart et Tall, référence ST15 du Le Barbenchon, titre abrégé et édition Chapman & Hall 2015. La chronologie du copyright éditeur, sa fiche et le catalogue universitaire attestent la quatrième édition 2015 du titre complet, distincte de l'édition 2002 et de la suivante. Aucun choix de support.
- 2354 : Marco, Mathématiques L3 Analyse, référence Laura Gay avec le sous-titre distinctif des 600 tests et exercices corrigés. Le catalogue universitaire donne explicitement la première édition du 26 juin 2009, avec le même ISBN et le même titre que les notices bibliographiques contemporaines. Aucun ISBN transféré de 1096.

Les onze réserves de la revue sont documentées individuellement dans `date-edition-review-431.tsv`. Notamment 2229, édition Springer 2016 mais autres citations fusionnées génériques pouvant désigner la version HAL, 1608/1609/1611/1612 dont le millésime ne distingue pas un tirage d'une édition, et 114/796 titres moins précis que 2354. Pas d'ordinal déduit d'un titre, d'une date ou d'une série.

- 1318 : Stoer et Bulirsch, Introduction to Numerical Analysis, titre et auteurs exacts dans les deux références originales Lyon et Scribd. Les notices de chacune des trois éditions anglaises attestent la traduction de l'allemand, indépendamment de l'ordinal et du support.

Quatre libellés ajoutés exclusivement dans des champs NULL. Totaux **1268 années, 651 éditions, 796 ISBN**. Les 3288 clés de revue restent présentes : 2621 A_REVOIR, 55 HOLD_DATE, 45 HOLD_EDITION et 567 ajouts cumulés. Aucun changement de titre, d’auteur, de sujet, de volume, de citation, de stock, d’ISBN, de date existante ou de dépendance. La revue indépendante de 24 autres notices, dont 1318, a fourni le nouveau libellé de traduction; les autres réserves sont conservées.

## Vérification

Aperçu, application, annulation et rejeu : procédure isolée PostgreSQL 17.12 port 55549. Empreintes du CSV et de la file dans `logs/metadata/431_queue_check.txt` et canonique dans `logs/metadata/431_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/431_metadata_test.txt`, exit 0.
