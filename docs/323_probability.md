# Step 323 · Combinatorics, probability and statistics

After [322](322_algebra.md), six new links bring the clean graph to **17 direct dependencies across 17 books**. Seven are essential and ten are recommendations. Readers can use equivalent sources for the required knowledge. The arrows below point from the book to read first to the book it prepares for. The [SQL manifest](../sql/data/323_dependencies.inc) stores the dependent book first.

## Why the path splits at introductory probability

The [roadmap](../data/drawio/mathematics-roadmap.drawio) connects subjects. Its [review script](../scripts/review/roadmap_probability.py) verifies the four directed edges and prints 26 titles under five headings. H and X abbreviate `HZ-TQ83FuogPrPlQnaqr-` and `XHwMdBdWKg2Phqc04OuS-`.

| Roadmap | Reading order | Decision and scope |
| --- | --- | --- |
| X83 · H79 → X78 | 529 Bories-Longuet and Ramírez Alfonsín → 1695 Darracq and Rombaldi | RECOMMENDED. Practise counting equally likely outcomes. Chapter 1 of 1695 already covers sets and counting. |
| X93 · X78 → X84 | 1695 → 2231 Cadre and Vial | ESSENTIAL for the calculations. Modelling independent tosses and computing the bias and mean squared error of the proportion of heads require discrete random variables and expectation. This classification is editorial. |
| X102 · X84 → X94 | 2231 ⇏ 2220 Billingsley | Omitted. The preface on pp. v–vi assumes combinatorial and discrete probability, elementary sets and rigorous calculus, particularly infinite series. The statistical applications in §19 do not establish an inference prerequisite. Chapters 2–3 develop measure and integration within the book. |
| X108 · X94 → X103 | 2220 → 1030 Bickel and Doksum | RECOMMENDED for asymptotic approximations. Review weak convergence and the central limit theorem in §§25 and 27. The 1977 text opens with probability, so students can start without the full measure course. |
| Editorial · X78 → X94 | 1695 → 2220 | ESSENTIAL. Chapters 1–4 provide sets, counting, events, conditioning and discrete variables. |
| Editorial · link to 321 | 1693 Rombaldi → 2220 | ESSENTIAL for limits and real calculus. Check numerical series separately. This selection covers part of Billingsley’s stated background. |
| Editorial · X84 → X103 | 2231 → 1030 | RECOMMENDED. Work through the coin example before comparing estimates under more general models (1977 edition, pp. 89 and 116 onwards). |

Both branches lead to 1030. Its two direct readings have a common foundation, so the closure counts five distinct prerequisites. On a clean restore neither 2231 nor 2220 depends even indirectly on the other. The [study views](database_design.md) count recommendations as well as essential links.

## Edition evidence checked on 2026-12-28

| ID | Edition and evidence | Catalogue ISBN-13 |
| ---: | --- | --- |
| 529 | [Graphes et combinatoire, Ellipses, 2015](https://www.editions-ellipses.fr/fr/accueil/1734-graphes-et-combinatoire-cours-avec-210-exercices-corriges-9782340005402.html), introductory enumerative combinatorics | 9782340005402 |
| 1695 | [Probabilités pour la Licence, De Boeck Supérieur, 1st ed., 2021, digital edition and contents](https://www.deboecksuperieur.com/numerique/9782807332874-probabilites-pour-la-licence). The [print edition](https://www.deboecksuperieur.com/livre/9782807332232-probabilites-pour-la-licence) has a different ISBN. | 9782807332874 |
| 2231 | [Statistique mathématique, Ellipses, 2012](https://www.editions-ellipses.fr/fr/accueil/2199-statistique-mathematique-cours-et-exercices-corriges-9782729873233.html), introductory scope and coin model. The catalogue adds “Master 1 et Agrégation” to the title. | 9782729873233 |
| 2220 · X99 | [Probability and Measure, Wiley, 3rd ed., 1995](https://books.google.com/books?id=z39jQgAACAAJ), [preface and contents](https://www.colorado.edu/amath/sites/default/files/attached-files/billingsley.pdf) | 9780471007104 |
| 1693 | [Éléments d’analyse réelle, EDP Sciences, 2004](https://publimath.fr/mcs04004/), sequences, derivatives and Taylor expansion. See also [321](321_analysis_topology.md). | 9782868836816 |
| 1030 · X105 | [Mathematical Statistics: Basic Ideas and Selected Topics, Prentice Hall, 1977](https://books.google.com/books?id=ucMfAQAAIAAJ), [first edition and ISBN](https://www.campusbooks.com/books/9780135641477-mathematical-statistics-basic-ideas-and-selected-topics), [comparison of the first and second editions](https://academic.oup.com/jrsssa/article/179/4/1128/7058682). The [Holden-Day record](https://catalog.library.tamu.edu/Record/in00000331470/Description) carries ISBN 0816207844. | 9780135641477 |

The [diagnostic query](../sql/diagnostics/review_323_editions.sql) returned 262 candidates. The three introductory texts are local alternatives. The Ross translations 1308 and 1367 lack edition and year, as do the Feller volumes 648–649, 2681–2682 and 3189–3190. We left these records, 1834 (no ISBN), Billingsley 3001 (2012 anniversary edition), undated Bickel and Doksum 2984 and all other metadata untouched.

## Preview, apply and undo

Verify the [320 restore](catalogue_guide.md#restore-step-320-for-replay), then apply 321 and 322 once. From the repository root, run each command separately against the intended database. Log each execution in [the audit log](../logs/execution_log.md).

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/323_probability_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/323_probability.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/10_validate_database.sql
```

Preview rolls back the [same transaction body](../sql/data/323_apply.inc). The migration serializes dependency writes, verifies all 11 earlier rows including notes, the six editions and cycle protection. Conflicts and repeat applications fail atomically. Other unrelated edges are allowed.

To reverse the batches, remove 323 first, then 322 and finally 321. Undo of 323 requires all six exact rows. Changing a note or removing one row cancels the entire operation. The schema cannot distinguish an independently recreated identical batch.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/323_probability_undo.sql
```

## Reproduce the checks

Use a non-root account, Python 3.10+, Bash, PostgreSQL 17, C.utf8, free loopback port 55439 and a new output directory. The [runner](../scripts/bash/restore_323_test.sh) retains its stopped private cluster and reports. Append `--review-only` for the edition export alone after the 320 checks.

```bash
python3 scripts/review/roadmap_probability.py
bash scripts/bash/restore_323_test.sh /usr/lib/postgresql/17/bin ../test323
```

The [combined tests](../scripts/tests/323_dependency_cycles.sql) use a clean catalogue. They check 34 reachable pairs, both branches, depth, study order, self-links, reversed edges and a cyclic update across all three steps. A temporary bridge is rolled back. The runner compares preview with application and verifies 22 protected fingerprints against 320. All 23 must match after preview, each refusal and each undo against the corresponding baseline. Ten intentional psql errors must each return 3 with the expected diagnostic. A separate replay tests an unrelated edge and protects edited and incomplete batches.
