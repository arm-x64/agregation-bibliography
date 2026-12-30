# Step 325 · Linear algebra, ODEs and PDEs

Already included in the [current 325 archive](../README.md#restore-the-enriched-catalogue); do not reapply it. For manual replay, apply once **after** the [historical 324 restore and fingerprint check](catalogue_guide.md#restore-step-324-for-replay). This step adds two recommendations to the existing 2,310 records.

## A reading path through three catalogue editions

| Read first → then | What to study | Why recommended |
| --- | --- | --- |
| 756 Lang → 1105 Demailly (Z59) | Review matrices, eigenvalues and eigenvectors. In chapter VII §2 of Demailly, use the eigenvalues of a constant matrix to classify planar trajectories. | This preparation targets linear systems. A reader can start scalar ODEs independently. |
| 1105 Demailly → 2993 Allaire (L5) | Review constant-coefficient linear systems (VII §2) and one-step methods (VIII). In Allaire §8.6.1, discretizing space leaves a finite system of ODEs in time, equation (8.58). Section 8.6.2 then discretizes time. | Allaire derives the system and introduces numerical schemes. This is a useful rehearsal for the parabolic chapter. It imposes no extra requirement on the earlier elliptic chapters. |

Both links are editorial choices for specific chapters. Neither author requires completion of the preceding book. The two recommendations do not imply that ODE preparation alone suffices for PDEs. The existing Brézis → Allaire link covers the functional analysis background. The [manifest](../sql/data/325_dependencies.inc) stores the dependent book first. Lang → Allaire is indirect.

### Edition evidence checked on 2026-12-29

- **756** · Serge Lang, *Linear Algebra*, Addison-Wesley, [second edition, 1971](https://catalogue1.biblio.enp.edu.dz/index.php?id=21276&lvl=notice_display), [indexed topics](https://books.google.com/books?id=zPzuAAAAMAAJ). This is the English edition used in [322](322_algebra.md). ISBN absent. French volumes 753 and 754 are distinct.
- **1105** · Jean-Pierre Demailly, *Analyse numérique et équations différentielles*, EDP Sciences, [fourth edition, 2016, print ISBN 9782759819263](https://www.uga-editions.com/menu-principal/collections-et-revues/collections/grenoble-sciences/analyse-numerique-et-equations-differentielles-239866.kjsp?RH=1494579493975). See the [contents](https://www.uga-editions.com/medias/fichier/tdm-analyse-numerique_1503402488907-pdf) and [chapter VII excerpt, p. 220](https://www.uga-editions.com/medias/fichier/extraits-analyse-numerique_1503390307563-pdf#page=10). Earlier records 2427, 1448 and 1604 and undated 2034 remain separate.
- **2993** · Grégoire Allaire, *Analyse numérique et optimisation*, Éditions de l’École Polytechnique, [revised second edition, 2012](https://www.cmap.polytechnique.fr/~allaire/livre2.html), [author's text, pp. 271–273](https://www.cmap.polytechnique.fr/~allaire/EXT_1255_8.pdf#page=285). The catalogue ISBN remains null. See [324](324_numerical_optimization.md) for the ambiguity with 2005 and the undated records.

## What the diagram establishes

The [inspection](../scripts/review/roadmap_differential_equations.py) checks endpoints, arrowheads and topic names in [Draw.io](../data/drawio/mathematics-roadmap.drawio). Z59 is `ZpYR9GBJYjBJ57970Wno-59` (Z49 → Z54). L5 is `xL-RMtT2ga-J8ltklIkg-5` (Z54 → L1). Both use the default end arrow. The ten child labels give titles and authors without editions. The [candidate query](../sql/diagnostics/review_325_editions.sql) returned 134 rows. None matched the ten title/author combinations. In particular, 788 is **Aaron** Strauss with Jack Macki on optimal control. The following editions provide evidence for interpreting the topic arrows only.

| Diagram book | Edition examined | Actual preparation |
| --- | --- | --- |
| Z55 William E. Boyce and Richard C. DiPrima, *Elementary Differential Equations and Boundary Value Problems* | [Wiley, 10th edition, ©2012, 9780470458310, preface p. ix](https://cs.mcgill.ca/~akroit/math/diffeq/Boyce%20and%20DiPrima%20Elementary%20Differential%20Equations%20and%20Boundary%20Value%20Problems.pdf#page=11) | Calculus is central. Matrix familiarity helps with systems. The arrow does not justify requiring a full linear algebra course before chapter 1. |
| L3 Walter A. Strauss, *Partial Differential Equations: An Introduction* | [Wiley, 2nd edition, 2008, 9780470054567](https://www.wiley.com/en-fr/shop/general-introductory-mathematics/partial-differential-equations-an-introduction-2nd-edition-p-9780470054567), [preface](https://studylib.net/doc/25670915/strauss) | Strong multivariable calculus and limited ODE and linear algebra background. |
| L2 Stanley J. Farlow, *Partial Differential Equations for Scientists and Engineers* | [Dover, 1993, 048667620X, originally Wiley 1982](https://obnb.uk/p8742383-partial-differential-equations-for-scientists-and-engineers), [preface and lessons](https://studylib.net/doc/28101019/partial-differential-equations-for-scientists-and-engineers) | The author explicitly assumes differential and integral calculus and ODEs. Separation of variables illustrates the need. |

No new notices, guessed ISBNs or links to homonyms. These external prerequisites are not assigned to a different author by analogy.

See the [ten candidate records](../data/review/ouvrages-candidats-325.csv) and [edition checks](325_candidates.md) for title variants, sources and unresolved identifications. These records are outside the catalogue.

## Preview, apply, test and undo

From the repository root, use the database restored using the historical 324 procedure above. The preview runs the same body and rolls it back. The graph test expects a clean 324 plus 325.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_324 -f sql/data/325_differential_equations_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_324 -f sql/data/325_differential_equations.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_324 -f scripts/tests/325_dependency_cycles.sql -f sql/10_validate_database.sql
```

[Apply](../sql/data/325_apply.inc) serializes dependency writes, checks all 22 prior rows including notes, the record count, the three editions and cycle protection. Unrelated edges may remain. A conflict, repeat or cycle aborts the transaction. To return to 324, undo 325 before any older step.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_324 -f sql/data/325_differential_equations_undo.sql
```

[Undo](../sql/data/325_differential_equations_undo.sql) requires both exact rows including kinds and notes. A missing or edited row cancels the entire deletion. An independently recreated identical pair of rows is indistinguishable.

## Reproduce the verification

Use a non-root account, Bash, Python 3.10+, PostgreSQL 17, C.utf8, free loopback port 55445 and a new output directory. The [runner](../scripts/bash/restore_325_test.sh) retains the stopped test cluster and reports. Append `--review-only` to stop after the edition query.

```bash
bash scripts/bash/restore_325_test.sh /usr/lib/postgresql/17/bin ../test325
```

The [combined test](../scripts/tests/325_dependency_cycles.sql) checks study order, exact edges, closure, depths and cycle rejection across all five steps. On the clean graph, Demailly gains three ancestors. Allaire, Hiriart-Urruty and Bonnans et al. each gain four. Rombaldi already reached Allaire through Brézis and is counted once. This gives **68 reachable pairs** (53 + 3 + 3 × 4), **24 direct edges** (8 essential and 16 recommended), depth 6 and no cycles.

The [execution log](../logs/metadata/325_execution.md) records the checksum, restore, nine expected refusals, preview, application, rollback and preservation checks. The disposable cluster ends with deliberately altered test fixtures. Do not export it. Use the [325 rebuild procedure](catalogue_guide.md#rebuild-step-325-from-step-324) to capture and verify the clean archive before those changes.
