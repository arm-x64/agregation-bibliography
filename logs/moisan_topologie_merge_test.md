## 2026-12-20 16:16:50 UTC — Inspect the Moisan–Vernotte topology and series pair

- Command: `bash scripts/bash/review_moisan_topologie_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after cbbb9a1, read-only. Same exact title, ordered authors and Ellipses; two citations and three print copies. [Université de Mostaganem](https://catalogue.univ-mosta.dz/fst/index.php?id=4877&lvl=author_see) distinguishes this 1991 volume from the 1992 volume with Nicolas Tosel.

## 2026-12-20 16:17:04 UTC — Verify the topology and series merge

- Command: `bash scripts/bash/review_moisan_topologie_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after cbbb9a1. Preview rolled back, apply committed, and the independent checks passed. Book 814 retains two citations and three print copies. Final catalogue: 2,468 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
