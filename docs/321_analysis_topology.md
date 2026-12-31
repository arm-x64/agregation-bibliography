# Step 321 · Analysis and topology

[The roadmap](../data/drawio/mathematics-roadmap.drawio) has 316 vertices and 101 connections with two resolved endpoints. Three other connectors lack an endpoint. Run `python3 scripts/review/roadmap_analysis_topology.py` to inspect topic arrows and the books grouped under them. The arrows used here connect **topics**. No Cartesian product of their reading lists is justified.

The [database design](database_design.md) stores the second book as `book_id`, the first as `prerequisite_id`. An essential edge identifies material needed for the indicated chapters. Equivalent prior knowledge suffices. A recommendation offers background that the reader can skip. Both count in cycle detection and in the study views.

## Editorial decisions

In this table H and X abbreviate the Draw.io edge prefixes `HZ-TQ83FuogPrPlQnaqr-` and `XHwMdBdWKg2Phqc04OuS-`. H109 links real analysis to general topology, H170 to complex analysis. H171 leads from general topology to mathematical analysis, X159 to functional analysis and X160 to advanced analysis.

| Read first → then | Kind | Evidence and scope |
| --- | --- | --- |
| 1693 → 1349 | RECOMMENDED | H109. Sequences and continuity on the real line give examples for metric topology. |
| 1693 → 453 | RECOMMENDED | H170. Compare real Taylor formulas with local holomorphic expansions. |
| 1349 → 3007 | ESSENTIAL | H171, X159. Completeness and continuous linear maps underpin the Banach theorems. |
| 1487 → 3007 | ESSENTIAL | Editorial addition for the Lp and Sobolev chapters. Lebesgue integration and dominated convergence are assumed here. No separate measure arrow is claimed. |
| 3007 → 1629 | RECOMMENDED | X160. Rudin develops Hilbert and Banach techniques in chapters IV–V. Prior exposure helps but is optional. |
| 1349 → 1078 | RECOMMENDED | H171, X159, X160. Review open sets and compactness for measure theory. Stein and Shakarchi develop Hilbert spaces themselves. |

## Editions checked on 2026-12-27

| ID | Edition and source | ISBN-13 |
| ---: | --- | --- |
| 1693 | [Rombaldi, Éléments d’analyse réelle](https://publimath.fr/mcs04004/), [EDP Sciences, 2004](https://www.decitre.fr/livres/elements-d-analyse-reelle-9782868836816.html) | 9782868836816 |
| 1349 | [Tisseron, Notions de topologie, Hermann, 1997](https://www.editions-hermann.fr/livre/notions-de-topologie-claude-tisseron) | 9782705660192 |
| 453 | [Amar and Matheron, Analyse complexe, Cassini, 2020](https://cassini.fr/38-analyse-complexe.html) | 9782842252670 |
| 1487 | [Briane and Pagès, Théorie de l’intégration, Vuibert, 6th ed., 2015](https://www.e.leclerc/fp/analyse-theorie-de-l-integration-convolution-et-transformee-de-fourier-licence-3-master-1-ecoles-d-ingenieurs-broche-9782311402261) | 9782311402261 |
| 3007 | [Brézis, Analyse fonctionnelle, Dunod, nouvelle présentation, 2005](https://catalogue-biblio.univ-setif.dz/pmb-science/opac_css/index.php?id=620&lvl=indexint_see) | 9782100493364 |
| 1629 | [Rudin, Analyse réelle et complexe, Dunod, 3rd ed., 2009](https://www.decitre.fr/livres/analyse-reelle-et-complexe-9782100534470.html) · [contents](https://adminbuc.univ-saida.dz/opac_css/index.php?id=22939&lvl=notice_display) | 9782100534470 |
| 1078 | [Stein and Shakarchi, Real Analysis, Princeton, 2005](https://press.princeton.edu/books/hardcover/9780691113869/real-analysis) · [volume III](https://www.jstor.org/stable/j.ctvd58v18) | 9780691113869 |

X4 is the Stein and Shakarchi title. X5 is represented by the French translation of Rudin. The other five selections are local teaching choices. The English Rudin records 894, 2872 and 2940 lack years and ISBNs. No dependency is copied to those records, to Brézis 538 or 1446, to Amar and Matheron 2994 or to Briane and Pagès 540. The [edition query](../sql/diagnostics/review_321_editions.sql) lists alternatives. The [guard](../sql/data/321_apply.inc) checks IDs, exact credits, titles, publishers, years, edition labels, ISBNs and null volume and subtitle fields against the restored records. ISBN alone cannot identify a row.

## Run on a verified step 320 restore

From the repository root, use a separate psql invocation for each action. Run the [step 320 checks](catalogue_guide.md#restore-step-320-for-replay) before applying. They expect an empty graph. The current 325 archive already includes this step.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/321_analysis_topology_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/321_analysis_topology.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/10_validate_database.sql
```

The preview rolls back. The migration inserts all six rows together and rejects existing pairs or a cycle anywhere in the combined graph. It leaves the trigger and schema intact. To undo a successful application, run the following command separately.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/321_analysis_topology_undo.sql
```

Undo requires all six pairs with their exact types and tagged notes. A missing or edited row cancels the transaction. Unrelated dependencies survive. As the table has no history column, an independently recreated byte-identical batch cannot be distinguished from the original.

## Reproduce the tests

Run as a non-root user with PostgreSQL 17, the C.utf8 locale, loopback port 55439 available and a fresh output directory. The [runner](../scripts/bash/restore_321_test.sh) starts and stops a private cluster and retains the test directory. Its four expected refusals print PostgreSQL errors. The runner checks each diagnostic and exit code. Record the invocation and outcome in [the execution log](../logs/execution_log.md).

```bash
bash scripts/bash/restore_321_test.sh /usr/lib/postgresql/17/bin ../test321
```

The suite tests edition drift, a pre-existing path, a repeated application, self and reverse links, a mixed four-book cycle, an UPDATE cycle and a valid reversal. It checks all 22 non-dependency fingerprints after apply and all 23 after preview and undo. Further isolated fixtures verify preservation of unrelated rows and refusal to undo an edited batch.
