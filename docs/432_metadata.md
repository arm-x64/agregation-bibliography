# Checkpoint 432 — éditions documentées

Base : catalogue 431, manifeste `454ea99dba3a0758a1e52a66ca816aa2bd749871`. Projection de staging vérifiée. Le filtre `screen_432_dated.py` conserve 243 notices sans ISBN, année renseignée et édition à revoir, après exclusion des revues individuelles.

- 2198 : Francinou/Gianella/Nicolas, Analyse 1. Réouverture ciblée de la réserve 426 grâce à de nouvelles preuves de la publication initiale de 2003. Le Barbenchon, clé FGN03, cite exactement la publication de 2003. Le catalogue Guelma (296 pages) et l'annonce de lancement du premier tome concordent; Strasbourg identifie une seconde édition revue et augmentée ultérieure. Le libellé original de 2003 n'affirme pas un ordinal ou un tirage physique et ne transfère pas l'ISBN de 662.
- 3003 : Bony, Cours d'analyse : théorie des distributions et analyse de Fourier. Lamboley ligne 13 cite exactement 2006, l'éditeur donne 2001 et Sudoc 305 atteste expressément le tirage 2006 de cette édition, parmi d'autres. Le libellé spécifie le tirage cité, pas un exemplaire ni les autres références génériques.
- 2953 : Hindry, Arithmétique. L'éditeur de la traduction anglaise identifie expressément l'original français Calvage et Mounet copyright 2008, corroboré par le catalogue Biskra DL2008 et une bibliographie universitaire contemporaine. Le millésime divergent de Publimath reste documenté; aucune date modifiée.
- 3033 : Hubbard et West, traduction française de l'anglais. Les deux tomes Cassini précisent la traductrice, le catalogue institutionnel de l'ancienne publication et la bibliographie IRD identifient la langue anglaise d'origine. Le qualificatif est commun aux deux volumes et aux manifestations françaises documentées, sans choisir le volume, son ISBN ou sa date.
- 194 : Crochemore et coauteurs, traduction anglaise du français. Le copyright de la publication Cambridge, la bibliographie des auteurs et leurs pages de recherche convergent sur l'original Vuibert 2001.
- 1861 : Abiteboul et coauteurs, édition originale anglaise. Site du livre et témoignage de l'auteur sur la traduction française, confirmé par la notice institutionnelle de la traduction et la BnF.
- 3193 : Van der Vaart, Asymptotic Statistics, texte original publié en 1998, selon la page de copyright Cambridge, le catalogue universitaire et le site de l'auteur. La première publication broché de 2000 reste distincte; pas d'année bibliographique ou d'ISBN ajouté.
- 63 : Dym/McKean, première édition. Éditeur actuel identifie la première édition du texte, les auteurs et titre correspondent malgré l'attribution des directeurs de collection; publication originale 1972 dans le dépôt Rockefeller et bibliographie de thèse Hokkaido explicitement première. La manifestation de 1985 n'est pas attribuée; aucun transfert d'ISBN.

Six autres réserves de la revue sont documentées individuellement dans `date-edition-review-432.tsv` (2491, 3160, 2549, 2550, 1901 et 2761). Les preuves de dates ou de volumes sans ordinal n'établissent pas de nouveau libellé.

Huit libellés ajoutés exclusivement dans des champs NULL. Totaux **1268 années, 659 éditions, 796 ISBN**. Les 3288 clés de revue restent présentes : 2613 A_REVOIR, 55 HOLD_DATE, 45 HOLD_EDITION et 575 ajouts cumulés. Aucun changement de titre, d’auteur, de sujet, de volume, de citation, de stock, d’ISBN, de date existante ou de dépendance. Les quatre dernières décisions proviennent de la cohorte indépendante.

## Vérification

Aperçu, application, annulation et rejeu : procédure isolée PostgreSQL 17.12 port 55550. Empreintes du CSV et de la file dans `logs/metadata/432_queue_check.txt` et canonique dans `logs/metadata/432_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/432_metadata_test.txt`, exit 0.
