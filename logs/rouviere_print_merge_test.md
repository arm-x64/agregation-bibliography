## 2026-12-20 15:16:31 UTC — Inspect the Rouvière paper duplicate

- Test command: `bash scripts/bash/review_rouviere_print_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS, read-only after 2b4542f. Same author, complementary ISBN forms, eight disjoint sources, four copies on 1023, no dependencies. Years disagree: 2015 on 1023, 2014 on 1104. [Cassini](https://cassini.fr/94-petit-guide-de-calcul-differentiel-4e-ed.html) gives 2015 and ISBN 9782842251864 for the fourth edition.

## 2026-12-20 15:16:45 UTC — Rehearse and apply the Rouvière paper merge

- Test command: `bash scripts/bash/review_rouviere_print_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 2b4542f. Preview rolled back, apply committed, and the independent checks passed. Book 1104 has eight citations, four copies and the publisher's date of 2015. The previous 2014 date is preserved in notes, and 1023 is archived. Final catalogue: 2,493 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
