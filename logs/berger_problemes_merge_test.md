## 2026-12-20 15:47:26 UTC — Inspect the Berger geometry problems pair

- Command: `bash scripts/bash/review_berger_problemes_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after e636a80, read-only. Same exact title, ordered contributors and publisher; two disjoint citations and three print copies. [BnF](https://catalogue.bnf.fr/ark:/12148/cb348967921) identifies Cédic/Nathan 1982, volume 6. Record the collaborator credit in a note without rewriting person links or original citations.

## 2026-12-20 15:47:36 UTC — Verify the Berger geometry problems merge

- Command: `bash scripts/bash/review_berger_problemes_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after e636a80. Preview rolled back, apply committed, and the independent checks passed. Book 511 retains two citations and three copies. Final catalogue: 2,478 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
