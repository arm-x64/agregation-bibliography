# Batch 014 — Dated print ISBNs with source-list checks

All eleven ISBN fields were blank. Original source identities and earlier editorial decisions were inspected. No target is sourced from the 2026 online jury list; the migration guards this explicitly. The values identify the selected bibliographic edition and are not a claim that the source supplied an ISBN or that a physical item's binding was inspected.

| ID | ISBN added | Selected edition | Evidence |
|---:|---|---|---|
| 833 | 9780133407389 | Prentice Hall, 1997 | [University of Michigan print record](https://books.google.com/books/about/Differential_Geometry_and_Its_Applicatio.html?id=_E_vAAAAMAAJ), [decision 187](../../../logs/187_oprea_test.md) |
| 937 | 9782225844508 | Masson 1994, 2nd edition | [Decision 199 and university catalogue](../../../logs/199_vauthier_test.md), [2019 internal jury list](https://www.devenirenseignant.gouv.fr/media/8945/download#page=90) |
| 1030 | 9780135641477 | Prentice Hall 1977 | [CiNii union catalogue](https://ci.nii.ac.jp/ncid/BA21642779) gives ISBN-10 0135641470; valid 13-digit equivalent confirmed by [print record](https://books.google.com/books/about/Mathematical_Statistics.html?id=ucMfAQAAIAAJ); [decision 202](../../../logs/202_bickel_test.md) |
| 1049 | 9780521826464 | Cambridge 2003, 2nd edition | [Cambridge front matter](https://assets.cambridge.org/97805218/26464/frontmatter/9780521826464_frontmatter.pdf#page=3), [author](https://vonzurgathen.online/modern-computer-algebra/), [decision 204](../../../logs/204_gathen_test.md) |
| 1086 | 9780127519562 | Academic Press 1994, 2nd edition, print | [University of Las Palmas course bibliography](https://www2.ulpgc.es/aplicaciones/proyectosdocentes/pdf.php?NUEVA=1&id_proyecto=43111#page=6), [edition-specific ISBN](https://campusstore.miamioh.edu/generating-functionology-2nd-wilf-herbert/bk/9780127519562), [decision 211](../../../logs/211_wilf_test.md). Not the ScienceDirect eISBN. |
| 1464 | 9782730215879 | École Polytechnique 2011 | [Publisher](https://portail.polytechnique.fr/editions/catalogue/sciences-fondamentales/mathematiques/elements-danalyse-et-dalgebre), [library](https://catalogue-biblio.univ-setif.dz/opac-science/index.php?id=5058&lvl=notice_display) |
| 1487 | 9782311402261 | Vuibert 2015, 6th edition | [University of Batna](https://pmb.univ-batna2.dz/opac_css/index.php?id=2573&lvl=author_see) |
| 1513 | 9782100720040 | Dunod 2014, French 3rd edition | [CiNii](https://ci.nii.ac.jp/ncid/BB26799298), [University of Annaba catalogue](https://biblio.univ-annaba.dz/wp-content/uploads/2016/04/catalogue-2015.pdf#page=75) |
| 1615 | 9782854289626 | Cépaduès 2011, 4th edition | [University of Saida](https://buc.univ-saida.dz/index.php?id=23515&lvl=notice_display) |
| 2220 | 9780471007104 | Wiley 1995, 3rd edition | [Open British National Bibliography](https://obnb.uk/p9741709-probability-and-measure), [decision 147](../../../logs/147_billingsley_test.md); 2012 anniversary edition unchanged |
| 3037 | 9782040071356 | Dunod 1977, 4th edition, tome II | [ENP library](https://catalogue1.biblio.enp.edu.dz/index.php?id=820&lvl=notice_display), [CNRS library](https://biblio.neel.cnrs.fr/index.php?id=7586&lang_sel=en_UK&lvl=notice_display), [decision 213](../../../logs/213_lelong_test.md); 1993 citation preserved |

## Holds
- 1109 Demazure has an online jury reference. Print ISBN 9782842251277 already belongs to paper record 607. No print ISBN assignment or merge; electronic identifier not yet confirmed.
- 1031 Biggs: Oxford 2002 second edition exists in two bindings with different identifiers, 9780198507178 and 9780198507185, as confirmed by [EMS review](https://ems.press/content/serial-issue-files/13638#page=26). No binding specified by original sources or decision 203.

All sources checked 2026-12-23. Preview rollback, guarded application, global validation and audit passed on isolated PostgreSQL 17; see execution log.
