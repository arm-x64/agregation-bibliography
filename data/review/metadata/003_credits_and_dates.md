# Metadata review — batch 003

Enrich author credits and other missing fields without choosing a format when the citation is silent. Reuse existing authority records, never create a second author identity merely to fill a blank. No merges or changes to previously recorded citations or stock. Possible title-based matches do not authorize a merge.

| ID | Added metadata | Evidence |
|---|---|---|
| 1087 | Jean-Étienne Rombaldi | [De Boeck](https://www.deboecksuperieur.com/livre/9782807360822-mathematiques-pour-l-agregation-externe-analyse), 1st ed. 2024; paper and ebook available. |
| 1088 | Walter Appel | [De Boeck](https://www.deboecksuperieur.com/livre/9782807361669-mathematiques-pour-l-agregation-externe-probabilites), 1st ed. 2024. |
| 1090 | Daniel Li | [Ellipses](https://www.editions-ellipses.fr/fr/accueil/15591-cours-danalyse-fonctionnelle-avec-200-exercices-corriges-2e-edition-9782340097995.html), 2nd ed. 2024. |
| 1091 | Jean-Étienne Rombaldi | [De Boeck](https://www.deboecksuperieur.com/livre/9782807332201-mathematiques-pour-l-agregation-algebre-et-geometrie), 2nd ed. 2021. |
| 1094 | Julien Rouyer; Valentin Massicot | [Publisher's cover, p. 1](https://www.editions-ellipses.fr/PDF/9782340105683_extrait.pdf#page=1) and [BnF](https://catalogue.bnf.fr/ark:/12148/cb48589128x) give this credit order. Publisher catalogue display reverses it; cover controls. |
| 1095 | Adrien Fontaine; Alexandre Gélin; Axel Rogue | [Ellipses](https://www.editions-ellipses.fr/fr/accueil/16000-maths-agregation-annales-corrigees-et-commentees-concours-2020-2025-9782340105539.html), 2025, confirmed by cover. |
| 1663 | Karine Madère; publisher Ellipses | [Publisher](https://www.editions-ellipses.fr/fr/accueil/6721-lecons-d-algebre-preparation-a-l-oral-de-l-agregation-de-mathematiques-9782729868277.html) and [Laghouat catalogue](https://lib.lagh-univ.dz/pmb/opac_css/index.php?id=50426&lvl=author_see). Source undated; year and ISBN left blank. |
| 1691 | Karine Madère; publisher Ellipses | [Publisher](https://www.editions-ellipses.fr/fr/accueil/6724-17053-developpements-d-analyse-preparation-a-l-oral-de-l-agregation-de-mathematiques-9782729857080.html), [Laghouat catalogue](https://lib.lagh-univ.dz/pmb/opac_css/index.php?id=14222&lvl=notice_display). Source undated; year and ISBN left blank. |
| 1670 | Éric Sorosina; publisher Ediscience | [BnF](https://catalogue.bnf.fr/ark:/12148/cb39065913w) and [Oran catalogue](https://maktabati.univ-usto.dz/pmb_mi/index.php?id=702&lvl=publisher_see). Edition not specified. |
| 1687 | Éric Sorosina | [BnF](https://catalogue.bnf.fr/ark:/12148/cb392858799) credits Sorosina as author with participation of Paul Métier. Add the primary author only; keep the collaborator role documented here since database has no role column. Edition/year/ISBN remain unspecified. |
| 2190 | publication year 2002 | [Springer](https://link.springer.com/book/9783540431367) exact ISBN and publication date. |
| 2339 | publisher PUF | [Djibouti university catalogue](https://bu.univ.edu.dj/pmb/opac_css/index.php?id=1156&lvl=author_see), and [Persée authority](https://education.persee.fr/authority/866459). PUF confirmed for both editions, but same ISBN appears with inconsistent 1982/1995 dates from sellers; leave year blank. |
| 2350 | EDP Sciences; 1996 | [EDP Sciences catalogue p. 42](https://www.nss-journal.org/doc_journal/librarian/_livres_catalog2010.pdf#page=42) lists 2-86883-455-8 and 1996, corroborated by [book catalogue](https://www.fnac.com/a1812332/Jacques-Lafontaine-Introduction-aux-varietes-differentielles). Existing title wording retained. |
| 2371 | year 1986; edition nouvelle édition revue et augmentée | [Sétif university catalogue](https://catalogue-biblio.univ-setif.dz/opac-science/index.php?id=558&lvl=indexint_see&main=) matches existing ISBN 2705660399 and title. |

The 5livres entries (1087–1095) are title/edition references, not verified media records. Paper and digital identifiers are different; no ISBN added here. Other bibliographic entries for these titles may already exist; do not merge. Prior holds on Isaac, Rideau, Calais remain unmodified.

## Test result

Preview and application succeeded on the isolated reviewed PostgreSQL 17.12 copy. Ten formerly unattributed books gained 13 existing-author links. Five publisher fields, three years and one edition label were filled; all previously existing links, all author identity records, the 3,082 original import rows, 3,211 citation links and 564 inventory rows were verified unchanged. Global integrity checks passed, and the audit now finds 90 blank author displays, 1,033 blank publishers, 1,740 blank years and 2,104 unspecified edition labels; ISBN audit unchanged.
