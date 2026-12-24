# Original jury PDF corrections and contributor rosters (277)

## OCR evidence

Source: repository archive `data/original/pdf/agreg.org__data__uploads__rapports__rapport_2026.pdf` ([jury report](https://agreg.org/data/uploads/rapports/rapport_2026.pdf)), corresponding raw CSV `data/csv/agreg.org__data__uploads__rapports__rapport_2026.csv`. The layout text and rendered pages 158, 169, 170 confirm the boundaries:

- 488, page 155: Baranger, *Analyse numérique*, Hermann. The next author's surname was appended to the publisher during OCR. Correct publisher only.
- 518, page 158: Biggs, *Discrete mathematics*, Oxford Science Publications. The latter was mistaken for a title. Correct title and publisher only. The report declares one copy, but this count is absent from 518's raw row. A neighboring malformed Bickel/Doksum source row associated with 1031 also contains "Discrete mathematics" and two counts; that is an extraction-boundary issue, not support for a separate count. Keep both records and all existing citation and stock rows unchanged. Separate future provenance/inventory correction required; do not sum declarations or assume the edition of the jury copy.
- 605, page 164: Demailly, *Analyse numérique et équations différentielles*, PU Grenoble. Do not assign year/ISBN because the specific printing is not stated.
- 691–695, page 169: all five Gostiaux volumes are PUF. Page 170 begins Goudon's *Mathématiques pour la modélisation et le calcul scientifique*, published by ISTE (696); OCR appended ISTE to the preceding Gostiaux row instead. Correct normalized publishers, preserve both raw rows exactly, no stock change. Corroboration: physical-reference 984 lists ISTE.

## Contributor corrections

- 373: original source actually names Pearson. [Agreg-maths development 604](https://agreg-maths.fr/dvpts/604) explicitly uses Pearson Algèbre 3. [Publimath](https://publimath.fr/m1u09010/) gives the identical twelve-person roster plus Aviva Szpirglas (editor). Add her as a credited contributor, as in 1640 and 1985. 
- 1777: exact full title and subtitle "Cours complet avec 400 tests et exercices corrigés" match the same Publimath record; also [APMEP review](https://apmep.fr/Mathematiques-L3-analyse). Add the twelve verified existing contributors in the same order as 1640/1985, preserve original cited editor. No unique ISBN or printing assigned; none of these records merged.
- 421: original [Agreg-maths reference](https://agreg-maths.fr/ressources/references/421) provides surname only. The first edition [Mostaganem university catalogue](https://catalogue.univ-mosta.dz/fsei/index.php?id=1803&lvl=notice_display) identifies Jean-Pascal Ansel and Yves Ducel, Ellipses 1996. The [2017 publisher listing](https://www.editions-ellipses.fr/fr/accueil/658-exercices-corriges-en-theorie-des-probabilites-9782340017436.html) confirms same contributors and imprint, as does [Sétif catalogue](https://catalogue-tech.univ-setif.dz/opac_css/index.php?id=11612&lvl=notice_display). Older Ellipses web listing has Jean-Pierre, but university catalogue of that exact older work identifies Jean-Pascal. Authority 26 only linked to 421; correct given name, add Yves Ducel (no pre-existing authority). Leave edition/year/ISBN open.

## Missing imprints

- 1136: [author HDR bibliography](https://webusers.imj-prg.fr/~maxime.zavidovique/articles/HDR-2021-soutenance.pdf#page=25) and [publisher catalogue](https://www.calvage-et-mounet.fr/ouvrages/page/5), Calvage & Mounet.
- 1139: [Publimath](https://publimath.fr/mcs99006/), Dunod.
- 1145: [Ellipses volume 1](https://www.editions-ellipses.fr/fr/accueil/10994-groupes-algebres-et-geometrie-tome-1-9782729843083.html).
- 1151: [Mostaganem](https://catalogue.univ-mosta.dz/fsei/index.php?id=1845&lvl=author_see), Ellipses.
- 1153: [Dunod second edition](https://www.dunod.com/sciences-techniques/calcul-differentiel-et-equations-differentielles-cours-et-exercices-corriges-0), existing edition "2" retained; no ISBN or reprint date.
- 1158: exact title and credits concordant with 1897, Dunod; [Florilège review](https://www.florilege-maths.fr/fiche/la-planete-r/).
- 1159: [Hermann publisher](https://www.editions-hermann.fr/livre/processus-stochastiques-et-applications-nicolas-bouleau), older and newer editions exist, no choice.
- 1161: exact title and contributor pair concordant with 736, Hermann; no printing chosen.
- 1162: [Springer](https://link.springer.com/book/10.1007/978-3-540-68402-2), no medium or printing chosen.

Holds: 1111 Perrin course vs Ellipses book; 1113/1120/1133/1134 generic series without volume (Masson vs Cassini); 1126 may describe author-hosted courses rather than published book; 1138 French translation Springer/Lavoisier; 1142–1144 original attribution conflicts (Bertin vs Fraysse); leave pending. No merges, edits to raw sources, citations or availability, or speculative ISBNs.
