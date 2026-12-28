# Metadata review — batch 001, 23 December 2026

Base: reviewed 2,310-book archive at SHA-256 `2e85d2d24c85adc24f21a79282f39e4daf552630f913efcabf48c173fd809837`.

First correct two checksum-invalid identifiers, then enrich the identifiers of already selected print editions. ISBNs identify the selected bibliographic edition, not the physical copy; previous editorial assignments are unchanged. No change to source quotations, copies, dates, authors or merge decisions.

| ID | Before | Proposed ISBN | Evidence |
|---|---|---|---|
| 791 | 9782225686408 | 9782225686405 | [Guelma university catalogue](https://pmb.univ-guelma.dz/opac_css/index.php?dcote=&id=28&lcote=0&location=1&lvl=section_see&main=&nb_per_page_custom=50&nbr_lignes=45535&nc=0&page=8&plettreaut=&ssub=0) gives the Masson exercises title, Malliavin–Warusfel, 128 pages and valid ISBN. Original undated citation unchanged; no year fixed. |
| 1013 | 2364936737 | 9782364936737 | [ESTIN catalogue](https://biblio.estin.dz/index.php?id=409&lvl=notice_display) gives sixth edition and ISBN-13. Existing source year 2019 is retained (catalogue deposit 2018). |
| 501 | blank | 9782100706112 | [Mostaganem university catalogue](https://catalogue.univ-mosta.dz/fst/index.php?id=5337&lvl=notice_display): Benzoni-Gavage, Dunod, second edition, 2014, print. |
| 650 | blank | 2225844674 | [BnF](https://catalogue.bnf.fr/ark:/12148/cb357143290): Ferrier, Masson 1994, revised/enlarged second edition. Prior assignment in [step 166](../../../logs/166_ferrier_test.md). |
| 651 | blank | 9782100599103 | [ENP catalogue](https://acatalogue1.biblio.enp.edu.dz/opac_css/index.php?id=40318&lvl=notice_display): Filbet, Dunod 2013, second print edition; previously agreed distinct from digital 981. |
| 656 | blank | 9782340016682 | [Ellipses](https://www.editions-ellipses.fr/fr/accueil/4261-algebre-et-calcul-formel-a-agregation-de-mathematiques-option-c-9782340016682.html): Foissy/Ninet, 2017, print; later digital edition kept separate. |
| 667 | blank | 9782705670849 | [BnF](https://catalogue.bnf.fr/ark:/12148/cb42222841s): Fresnel, Hermann 2010, third edition, print, corresponding to step 172. |

Preview and apply only on verified isolated test copy, using the guarded migration `sql/data/214_metadata_isbn.sql`. Do not replace the historical reviewed archive.

## Test result

Preview and apply successful on isolated PostgreSQL 17.12. All seven updates accepted; the validation report returned no error rows. No equivalent ISBN already on another record for the seven proposed identifiers. All other book fields, the 3,082 raw import rows, the 3,211 citation links, 564 stock rows and author credits remained unchanged. This batch is published as a replayable migration, not an overwrite of the validated base dump.
