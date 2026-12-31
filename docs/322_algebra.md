# Step 322 · Algebra and number theory

After [step 321](321_analysis_topology.md), this batch adds five reading relationships. On a clean restore the combined graph contains **11 direct links** across **12 books**. Four links are essential and seven are recommendations. All 23 reachable pairs count in the study views.

## What to read first

The [roadmap](../data/drawio/mathematics-roadmap.drawio) connects subjects. H and X stand for `HZ-TQ83FuogPrPlQnaqr-` and `XHwMdBdWKg2Phqc04OuS-`. The [review script](../scripts/review/roadmap_algebra.py) checks each endpoint and lists the 23 titles grouped under the five subjects. The selections below are manual. An essential link refers to knowledge needed for specific chapters. Readers can use an equivalent source.

| Topic arrow | Read first → then | Kind | Why |
| --- | --- | --- | --- |
| H115 · H70 → H110 | 2412 Bordellès → 1064 Risler and Boyer | RECOMMENDED | Chapter 2 of Bordellès gives practice with Bézout and congruences. Risler and Boyer cover arithmetic in chapter 1, so a separate first course is optional. |
| H132 · H110 → H127 | 1064 Risler and Boyer → 756 Lang | RECOMMENDED | Sections on polynomial roots and fields (chapters 5–6) help explain why eigenvalues can depend on the field. This suggestion applies to that part of linear algebra. One can start vectors and matrices directly. |
| X34 · H127 → X24 | 756 Lang → 3089 Lang | RECOMMENDED | Review concrete examples of eigenvectors and characteristic polynomials before chapters XIII–XIV on matrices and the structure of an endomorphism. Lang develops this material in the graduate text as well. |
| X76 · X24 → X73 | 3089 Lang → 3097 Ireland and Rosen | ESSENTIAL | Lang V–VI cover algebraic extensions and Galois theory. Ireland and Rosen assume Galois theory in later chapters. Much of chapters 1–11 can be read earlier. |
| Editorial link to 321 | 453 Amar and Matheron → 3097 Ireland and Rosen | ESSENTIAL | The authors explicitly require complex analysis for chapters 16 and 18 (zeta and L-functions). Review holomorphic functions and singularities. This fifth link has no Draw.io arrow. |

As in the [database design](database_design.md), the **second** book is `book_id`, the first is `prerequisite_id`. The two paths to Ireland and Rosen start at 2412 and 1693. The second runs through the existing 1693 → 453 recommendation. The study views include both paths even when reading only the elementary chapters.

## Evidence checked on 2026-12-27

| ID | Edition and subject evidence | ISBN-13 in catalogue |
| ---: | --- | --- |
| 2412 | Olivier Bordellès, [Thèmes d’arithmétique, Ellipses, 2006](https://publimath.fr/m1u06003/), [publisher](https://www.editions-ellipses.fr/fr/accueil/1731-themes-d-arithmetiques-avec-plus-de-85-exercices-corriges-9782729827144.html) | 9782729827144 |
| 1064 | Jean-Jacques Risler and Pascal Boyer, [Algèbre pour la Licence 3, Dunod, 2006](https://www.dunod.com/sciences-techniques/algebre-pour-licence-3-groupes-anneaux-corps), [authors’ introduction and contents](https://excerpts.numilog.com/books/9782100494989.pdf) | 9782100494989 |
| 756 | Serge Lang, [Linear Algebra, Addison-Wesley, 2nd ed., 1971](https://catalogue1.biblio.enp.edu.dz/index.php?id=21276&lvl=notice_display), [1971 text and index terms](https://books.google.com/books?id=zPzuAAAAMAAJ) | NULL |
| 3089 | Serge Lang, [Algebra, Springer, revised 3rd ed., 2002](https://www.decitre.fr/livres/algebra-9780387953854.html), [contents](https://www.gbv.de/dms/goettingen/336254466.pdf) | 9780387953854 |
| 3097 | Kenneth Ireland and Michael Rosen, [A Classical Introduction to Modern Number Theory, Springer, 2nd ed., 1990](https://link.springer.com/book/10.1007/978-1-4757-2103-4), [preface pp. vii–viii](https://gaetan.chenevier.perso.math.cnrs.fr/GT/ireland_rosen.pdf#page=8) | 9780387973296 |
| 453 | Éric Amar and Étienne Matheron, [Analyse complexe, Cassini, 2020](https://cassini.fr/38-analyse-complexe.html) | 9782842252670 |

H129 and X28 match the two Lang titles. For 756 the title, author, publisher, year and edition identify the second edition. The catalogue has no ISBN for this row and does not specify the printing. The [guard](../sql/data/322_apply.inc) requires that ISBN to remain NULL. The French volumes 753–754 and other Lang algebra records 755, 1257 and 1513 are separate.

Bordellès, Risler and Boyer, and Ireland and Rosen are local choices for H70, H110 and X73. The [candidate query](../sql/diagnostics/review_322_editions.sql) found no matching Burton, Koshy or Kenneth Rosen introductory text, or Marcus *Number Fields*. The Niven records 830 and 2837 are *Irrational Numbers*. Records 714 and 2736 are by Hardy and Wright. Neither matches X74. For H110 the selected edition explicitly connects integer arithmetic and polynomial roots. No link is inferred for Artin 2560 or 483, undated Rotman 1387, undated Axler 1382, or the undated Ireland and Rosen entries 728 and 2747. All metadata stays unchanged.

## Apply and reverse

Verify the [320 restore](catalogue_guide.md#restore-step-320-for-replay) and apply [321](321_analysis_topology.md) once. Run each command from the repository root in a separate process. The preview uses the same SQL as the migration and rolls back.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/322_algebra_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/322_algebra.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/10_validate_database.sql
```

The migration locks dependency writes and checks the exact six rows of 321, the selected editions and the cycle trigger. Existing unrelated edges are allowed. A conflicting pair, repeat application or cycle aborts the transaction. To remove 322 before any rollback of 321, run separately:

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 -f sql/data/322_algebra_undo.sql
```

Undo requires all five pairs, kinds and notes from the [manifest](../sql/data/322_dependencies.inc). Any edit or omission cancels the entire deletion. An independently recreated identical batch is indistinguishable because the table has no history column.

## Reproduce the review and tests

Use a non-root account, PostgreSQL 17, C.utf8, free loopback port 55439 and a new test directory. Record runs in the [execution log](../logs/execution_log.md).

```bash
python3 scripts/review/roadmap_algebra.py
bash scripts/bash/restore_322_test.sh /usr/lib/postgresql/17/bin ../test322
```

The [runner](../scripts/bash/restore_322_test.sh) retains its stopped private cluster and reports. Append `--review-only` to stop after the 320 checks and candidate export. The full run expects seven psql refusals with exit 3 and checks fingerprints after each. It compares preview and application, runs the [combined graph tests](../scripts/tests/322_dependency_cycles.sql) and validates all 22 non-dependency fingerprints. All 23 must match at each rollback point. A separate replay checks that an unrelated edge survives and an edited batch cannot be removed.
