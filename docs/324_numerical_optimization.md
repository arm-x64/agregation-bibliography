# Step 324 · Numerical analysis and optimization

After [step 323](323_probability.md), five new links bring the clean graph to **22 direct dependencies across 22 books**: eight essential links and fourteen recommendations, with 53 distinct reachable pairs. An essential link refers to knowledge required by the specified chapters, not an obligation to buy the named book. A reader can use an equivalent course.

## Reading paths and editorial decisions

The [roadmap](../data/drawio/mathematics-roadmap.drawio) links fields rather than particular editions. [The inspection script](../scripts/review/roadmap_numerical_optimization.py) checks actual arrowhead direction, rather than assuming raw XML endpoints encode the direction, and lists the titles in the seven topics. H, X, T, Z, W abbreviate `HZ-TQ83FuogPrPlQnaqr-`, `XHwMdBdWKg2Phqc04OuS-`, `TdLw2zF5TJnS2Xj7bHxv-`, `ZpYR9GBJYjBJ57970Wno-`, and `wSUD1_3KXSA2d0AoZhnN-` respectively.

| Topic arrow | Read first → then | Decision |
| --- | --- | --- |
| H126 · H63 → H119 | 1693 Rombaldi → 1105 Demailly | RECOMMENDED. Revise derivatives, Taylor estimates, integration and convergence before chapters II–IV on approximation, quadrature and iterative equations. Demailly provides a reference formulary, so this is optional preparation. |
| T1 · H153 → X133 | 1096 Marco et al. → 2993 Allaire | RECOMMENDED. Part VI of the L3 text introduces differentials and extrema; prepare for chapter 10 of Allaire on conditions for constrained minimization and gradient or Newton algorithms. Allaire develops this framework. |
| X132 · X133 → X139 | 2993 Allaire → 2037 Hiriart-Urruty | RECOMMENDED. Chapter 10 covers the optimization setup and duality; Hiriart-Urruty develops exercises on projections and subdifferentials in chapters 6–7. The exercise collection supplies its own reminders. |
| Editorial | 2037 Hiriart-Urruty → 526 Bonnans et al. | ESSENTIAL. The authors of 526 explicitly assume prior knowledge of optimality conditions and Lagrange multipliers; chapters 2–3 of 2037 supply practice in those topics, and chapter 4 covers duality. |
| Editorial bridge to 321 | 3007 Brézis → 2993 Allaire | RECOMMENDED. Review Hilbert spaces, variational methods and Sobolev spaces for Allaire's chapters 3–4. Allaire provides the relevant theory and a Hilbert-space appendix. This is not a requirement for the first examples of numerical simulation. |
| H125 · Z117 → H119 | Omitted | Programming is useful for implementing numerical methods but no verified Python edition is needed to read the chosen theoretical text. Allaire's companion exercises, for example, use Scilab and FreeFem++. |
| W106 · X188 → X133 | Omitted | The differential-geometry topic arrow is not a sufficient reason to require a geometry text before ordinary finite-dimensional optimization. The selected optimization chapters do not establish such a prerequisite. |

These are local choices, not identifications of the roadmap's English-language book nodes. No Cartesian product of topic members is inserted. As defined in the [database design](database_design.md), displayed A → B is stored as `book_id = B, prerequisite_id = A`. The two incoming reading paths to Allaire merge with the existing analysis/topology component; the longest path in the clean combined graph has five edges.

## Evidence checked on 2026-12-28

| ID | Exact catalogue edition and content evidence | ISBN stored |
| ---: | --- | --- |
| 1693 | [Rombaldi, Éléments d'analyse réelle, EDP Sciences, 2004](https://publimath.fr/mcs04004/); real continuity, derivatives, Taylor and sequences | 9782868836816 |
| 1105 | [Demailly, Analyse numérique et équations différentielles, EDP Sciences, fourth edition, May 2016, print ISBN](https://www.uga-editions.com/menu-principal/collections-et-revues/collections/grenoble-sciences/analyse-numerique-et-equations-differentielles-239866.kjsp?RH=1494579493975), [contents](https://www.uga-editions.com/medias/fichier/tdm-analyse-numerique_1503402488907-pdf) | 9782759819263 |
| 1096 | [Marco et al., Mathématiques L3. Analyse, Pearson Education, 2009, roster and contents](https://publimath.fr/m1u09009/), including differential calculus (part VI) | 9782744073502 |
| 2993 | [Allaire, Analyse numérique et optimisation, Éditions de l'École Polytechnique, second revised edition (2012), author's edition note](https://www.cmap.polytechnique.fr/~allaire/livre2.html), [publisher](https://portail.polytechnique.edu/editions/catalogue/sciences-fondamentales/mathematiques-appliquees/analyse-numerique-et-optimisation), [contents](https://portail.polytechnique.edu/editions/sites/editions/files/content/pages/documents/2024-12/table-des-matieres_55.pdf). The 2012 publisher page lists 9782730212557, but the author also gives its ISBN-10 equivalent for the 2005 edition. The catalogue row's explicit year and edition distinguish the selected edition; no identifier or printing is inferred. | NULL |
| 2037 | [Hiriart-Urruty, Optimisation et analyse convexe, EDP Sciences, 2009, university catalogue](https://catalogue.univ-mosta.dz/fst/index.php?id=5186&lvl=author_see), and [original edition in Google Books](https://books.google.com/books/about/Optimisation_et_analyse_convexe.html?hl=en&id=dMaair9Q3ksC&output=html_text). [Publisher](https://laboutique.edpsciences.fr/produit/48/9782759807000/optimisation-et-analyse-convexe) lists the print ISBN 9782759803736 and chapters. The 2009 record's exact title, author, publisher and year support the match, but its format and ISBN are not in the catalogue. The publisher separately lists digital identifiers. | NULL |
| 526 | [Bonnans, Gilbert, Lemaréchal, Sagastizábal, Optimisation numérique, Springer, 1997, first edition](https://link.springer.com/book/9783540631835), print ISBN and explicit prerequisites. The catalogue has abbreviated the title and first author's given name. | 9783540631835 |
| 3007 | Brézis, Analyse fonctionnelle, Dunod, 2005, nouvelle présentation; [edition evidence in 321](321_analysis_topology.md) | 9782100493364 |

The [candidate query](../sql/diagnostics/review_324_editions.sql) returned 166 rows. Allaire 1480 is explicitly 2005, and 450/962 are undated. Hiriart-Urruty 986 is undated. They remain untouched. Filbet 651 and 981 have separate identifiers; no conflation is attempted. Ciarlet 1643 has a known print identifier but conflicting 2006/2007 source dates, and the roadmap numerical analysis titles do not match an exact verified catalogue edition from this query. No relation is inferred from that ambiguity. There are no catalogue metadata corrections in this step.

## Preview, apply, undo

Verify the [320 archive](catalogue_guide.md#restore-step-320-for-replay), then apply 321, 322 and 323 once in that order. From the repository root, against a chosen test database:

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/324_numerical_optimization_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/324_numerical_optimization.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/10_validate_database.sql
```

Preview rolls back the [same transaction body](../sql/data/324_apply.inc). The migration serializes dependency writes, requires all 17 exact prior rows, guards seven catalogue records and requires active cycle protection. It permits unrelated edges, but a conflicting pair, repeat application or cycle aborts atomically.

Reversing all four steps requires undo 324 first, then 323, 322, 321.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/324_numerical_optimization_undo.sql
```

Undo requires all five exact pairs, kinds and notes from the [manifest](../sql/data/324_dependencies.inc). A changed note or missing row cancels the entire operation. The schema cannot distinguish an independently recreated identical batch.

## Reproduce the checks

Use a non-root account, Python 3.10+, Bash, PostgreSQL 17, C.utf8, free loopback port 55443 and a new output directory. The [runner](../scripts/bash/restore_324_test.sh) restores the immutable 320 archive into a private PostgreSQL cluster, runs prior migrations/tests, previews and applies 324, then undoes all four steps. It retains the stopped cluster and reports.

```bash
python3 scripts/review/roadmap_numerical_optimization.py
bash scripts/bash/restore_324_test.sh /usr/lib/postgresql/17/bin ../test324
```

The [combined graph test](../scripts/tests/324_dependency_cycles.sql) checks exact rows, 53 reachable pairs, both kinds, depth, study order, absence of the omitted 323 path, self-links, reversed edges and a cyclic update traversing test-only cross-batch bridges. Eleven intentional failures must each return psql status 3 with the expected diagnostic. All 22 non-dependency fingerprints match 320 after application, and all 23 match each baseline after preview, each refusal and each undo. Unrelated rows survive undo; edited and incomplete batches are protected. The [separate execution journal](../logs/metadata/324_execution.md) includes actual commands, results and the failed initial attempt.

The [current archive](../README.md#restore-the-enriched-catalogue) already includes 321–324. See the [rebuild procedure](catalogue_guide.md#rebuild-step-324-from-step-320) to reproduce the export.
