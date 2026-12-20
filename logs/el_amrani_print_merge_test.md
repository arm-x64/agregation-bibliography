## 2026-12-20 15:21:24 UTC — Inspect the El Amrani pair

- Test command: `bash scripts/bash/review_el_amrani_print_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after e121ca7. Exact matching titles, author, publisher and 2011; six disjoint sources, no holdings or dependencies. The edition field is unspecified on both records.

## 2026-12-20 15:21:28 UTC — Inspect El Amrani original citations

- Test command: `bash scripts/bash/review_el_amrani_print_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect | tail -n 15`.
- SUCCESS, read-only. Two sources on 1498 explicitly give Ellipses and 2011; other citations give the title and author without a conflicting date or edition. [Ellipses](https://www.editions-ellipses.fr/fr/accueil/3910-suites-et-series-numeriques-suites-et-series-de-fonctions-9782729870393.html) confirms the 2011 book and ISBN-13 9782729870393.

## 2026-12-20 15:21 UTC — El Amrani rehearsal and verifier mismatch

- Test command: `bash scripts/bash/review_el_amrani_print_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- PARTIAL (exit 3). Preview rolled back and apply committed within the isolated test. The separate verifier still expected 2005 from the earlier template instead of 2011; it must be corrected and rerun independently.

## 2026-12-20 15:21:42 UTC — Verify the completed El Amrani merge

- Test command: `bash scripts/bash/review_el_amrani_print_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" check`.
- SUCCESS with the corrected year check. Book 1498 has six citations and the publisher's ISBN; 999 is archived. Final catalogue: 2,491 books, 3,082 original rows, 3,211 citation links and 564 holdings rows. No holdings or dependency changes.
