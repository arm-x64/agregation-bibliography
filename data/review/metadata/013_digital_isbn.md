# Batch 013 — Distinguish paper editions and electronic editions

The previous format decisions govern this pass, not only the normalized title/year. Batch 012 mistakenly assigned the print ISBN to digital notice 963. The guarded forward migration corrects that mistake without rewriting the earlier migration. The 2021 publication year is independently corroborated for the digital edition. The four other eISBNs are newly identified. No citation links, stock, other metadata, or record identities changed.

| ID | Before → after | Existing edition | Evidence |
|---:|---|---|---|
| 963 | 9782340046191 → 9782340046726 | Ellipses, 2nd edition, 2021 digital | [Prior decision 142](../../../logs/142_bailly_test.md), [publisher print/digital distinction](https://www.editions-ellipses.fr/fr/accueil/13485-arithmetique-et-cryptologie-2e-edition-9782340046191.html), [2021 eISBN](https://www.perlego.com/fr/book/3241090/arithmtique-et-cryptologie-2e-dition-pdf). Separate 486 (2012 paper) unchanged. |
| 981 | blank → 9782100600540 | Dunod, 2nd edition, 2013 digital | [Prior digital decision 167](../../../logs/167_filbet_test.md), [2013 PDF ISBN record](https://www.decitre.fr/ebooks/analyse-numerique-algorithme-et-etude-mathematique-2e-edition-9782100600540_9782100600540_9.html); distinct from 2024 digital reissue 9782100873814. Paper 651 unchanged. |
| 982 | blank → 9782340080010 | Ellipses, 2nd edition, 2023 digital | [Prior decision 168](../../../logs/168_foissy_test.md), [publisher](https://www.editions-ellipses.fr/fr/accueil/14799-27450-algebre-et-calcul-formel-agregation-de-mathematiques-option-c-2e-edition-9782340078567.html). The previously flagged print ISBN collision with 1006 is avoided; digital ISBN is distinct. Both 656 and 1006 unchanged. |
| 997 | blank → 9782100787111 | Dunod, 3rd edition, 2018 digital | [Prior decision 200](../../../logs/200_vergnaud_test.md), [2018 PDF ISBN](https://www.decitre.fr/ebooks/exercices-et-problemes-de-cryptographie-3e-ed-9782100787111_9782100787111_9.html). Paper 938 unchanged. |
| 3204 | blank → 9782340057005 | Ellipses, 2nd enlarged edition, 2019 digital | [Prior decision 175](../../../logs/175_garet_test.md), [publisher](https://www.editions-ellipses.fr/fr/accueil/4593-14919-de-l-integration-aux-probabilites-2e-edition-augmentee-9782340030206.html). Paper 676 unchanged. |

994 (Rombaldi) remains unresolved as to digital file format: [EDP Sciences](https://laboutique.edpsciences.fr/produit/1101/9782759824199/analyse-matricielle-cours-et-exercices-resolus) lists distinct PDF and EPUB ISBNs, 9782759824199 and 9782759828128, and [decision 189](../../../logs/189_rombaldi_test.md) preserves the distinction between paper and digital without identifying the file format. No change.

For subsequent dated ISBN enrichments, inspect `data/review/duplicate_edition_holds.md`, the prior per-title test logs and original source list identity first (not merely raw citation text); reject ambiguous binding/file formats. No ISBN should be copied across media. 

Preview rollback, guarded application, global validation, and metadata audit passed on the isolated PostgreSQL 17 copy. See execution log.
