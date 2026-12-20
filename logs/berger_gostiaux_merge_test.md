## 2026-12-20 15:32:59 UTC — Inspect the Berger–Gostiaux pair

- Command: `bash scripts/bash/review_berger_gostiaux_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS on the post-Allouche–Shallit isolated catalogue. Direct terminal pull was blocked by network policy; the GitHub connector independently confirmed work at 89779a3. Two disjoint citations with the same title, authors and publisher, two copies on 512, and no dependencies. [Indiana University](https://iucat.iu.edu/catalog/834584/librarian_view) and [USTO](https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=1731&lvl=notice_display) identify the Armand Colin print edition as 1972.

## 2026-12-20 15:33:11 UTC — Verify the Berger–Gostiaux merge

- Command: `bash scripts/bash/review_berger_gostiaux_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 89779a3. Preview rolled back, apply committed, and the independent checks passed. Book 512 has two citations and two unchanged copies. Final catalogue: 2,482 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
