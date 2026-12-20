## 2026-12-20 16:44:26 UTC — Inspect the Rémi Goblot pair

- Command: `bash scripts/bash/review_goblot_algebre_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 7703dbf, read-only. Same exact title, author and Masson, two citations and two print copies. [Université de Tizi-Ouzou](https://www.ummto.dz/fgei/opac-fgei/index.php?id=186&lvl=indexint_see&main=) identifies the 1996 Masson print book and ISBN 9782225853081.

## 2026-12-20 16:44:43 UTC — Verify the Rémi Goblot merge

- Command: `bash scripts/bash/review_goblot_algebre_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 7703dbf. Preview rolled back, apply committed, and the independent checks passed. Book 682 retains two citations and two print copies. Final catalogue: 2,452 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
