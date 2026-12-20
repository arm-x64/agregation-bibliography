## 2026-12-20 16:42:14 UTC — Inspect the Michel Willem pair

- Command: `bash scripts/bash/review_willem_analyse_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 97ef447, read-only. Same exact title, author and Cassini, two citations and three print copies. [Cassini](https://cassini.fr/37-analyse-fonctionnelle-elementaire.html) confirms 2003 and ISBN 9782842250669.

## 2026-12-20 16:42:24 UTC — Verify the Michel Willem merge

- Command: `bash scripts/bash/review_willem_analyse_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 97ef447. Preview rolled back, apply committed, and the independent checks passed. Book 950 retains two citations and three print copies. Final catalogue: 2,454 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
