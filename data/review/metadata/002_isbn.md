# Metadata review — batch 002

Reconcile ISBNs with already selected editions, preserving all title/author/year/edition assignments and separate media records. Previous source attribution is unchanged: a print ISBN is associated with a bibliographic edition, not proof of the physical copy's printing.

| ID | ISBN added | Authority and rationale |
|---|---|---|
| 662 | 9782842250317 | [Strasbourg mathematics library](https://bibmath.math.unistra.fr/Record.htm?idlist=416&record=19540973124913681559) links the 2003 Analyse 1 edition of Francinou, Gianella and Nicolas; distinct from the 2007 edition. |
| 663 | 9782842250331 | [Mostaganem university catalogue](https://catalogue.univ-mosta.dz/fst/index.php?id=4998&lvl=notice_display): Analyse 2, Cassini, 2005, print. |
| 676 | 9782340030206 | [Ellipses catalogue](https://www.editions-ellipses.fr/fr/2-accueil?page=233&resultsPerPage=20) gives the second edition, 28 May 2019; [prior decision 175](../../../logs/175_garet_test.md) selects the paper edition, younger digital record 3204 untouched. |
| 735 | 9782842251611 | [Cassini](https://cassini.fr/14-series-de-fourier-et-ondelettes.html): Kahane–Lemarié-Rieusset, second edition, 2016. |
| 882 | 9782868834256 | [Sétif university catalogue](https://repository.univ-setif.dz/1/pmb-science/opac_css/index.php?id=62&lvl=publisher_see): Rombaldi, Analyse matricielle, EDP Sciences 1999. |
| 938 | 9782100784615 | [ENP catalogue](https://catalogue1.biblio.enp.edu.dz/index.php?id=40729&lvl=notice_display): Vergnaud, third edition, 2018, paper. Digital record 997 untouched. |
| 3019 | 9782842251352 | [Strasbourg mathematics library](https://bibmath.math.unistra.fr/Record.htm?idlist=416&record=19540973124913681559): Analyse 1, revised and enlarged second edition, 2007. |

## Deferred evidence

- Hardy–Wright 714: [OUP's 2008 edition](https://academic.oup.com/book/54489) lists 9780199219858 and [OUP's other print binding](https://india.oup.com/product/an-introduction-to-the-theory-of-numbers-sixth-edition-9780199219865/) lists 9780199219865. The citation does not specify binding. Leave the ISBN blank.
- 659: additional primary catalogue verification for the first 2001 Algèbre 1 edition is pending; BnF direct page did not load at this check.
- 897: check the exact 2007 ISBN in the authority record, not a later printing.
- 963, 981, 997, 3204 and 982: electronically supplied editions, verify eISBN specifically; no print identifier substituted.
- 933 / 1026: **new potential duplicate exposed by enrichment**. [Ellipses](https://www.editions-ellipses.fr/fr/accueil/13760-theorie-des-groupes-2e-edition-9782340057241.html) gives the second edition, 2021, ISBN-13 9782340057241. Record 1026 already carries equivalent ISBN-10 2340057248 and the extended title. Record 933 was assigned that edition editorially, but its source does not specify the edition. Preview guard rejected the proposed ISBN; do not merge or modify either record during metadata enrichment.

## Verification

Successful preview rollback, application and global integrity checks on isolated PostgreSQL 17.12. Seven ISBN additions, 2,165 missing ISBNs and zero invalid checksums. The rejected preview and generator are preserved in the rehearsal directory. No source, inventory, author or other book fields changed.
