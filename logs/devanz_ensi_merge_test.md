## 2026-12-20 15:53:14 UTC — Inspect the Devanz–Elhodaïbi ENSI tome 2 pair

- Command: `bash scripts/bash/review_devanz_ensi_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after c345d1e, read-only. Same tome 2, ordered authors and Ellipses, two citations and four print copies. [BnF](https://catalogue.bnf.fr/ark:/12148/cb352896090) confirms 1988, tome 2 (Algèbre, géométrie), ISBN-10 272988839X.

## 2026-12-20 15:53:25 UTC — Verify the Devanz–Elhodaïbi ENSI tome 2 merge

- Command: `bash scripts/bash/review_devanz_ensi_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after c345d1e. Preview rolled back, apply committed, and the independent checks passed. Book 613 retains two citations and four print copies, with the verified 1988 date and ISBN. Final catalogue: 2,473 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
