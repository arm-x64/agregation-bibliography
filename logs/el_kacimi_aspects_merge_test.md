## 2026-12-20 16:26:32 UTC — Inspect the El Kacimi collective work pair

- Command: `bash scripts/bash/review_el_kacimi_aspects_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after ac0d2c1, read-only. Same exact title, all four ordered credits and Ellipses, two citations and three print copies. [Publimath](https://publimath.fr/m2u99009/) confirms the 1998 Ellipses book, ISBN 9782729868352.

## 2026-12-20 16:26:42 UTC — Verify the El Kacimi collective work merge

- Command: `bash scripts/bash/review_el_kacimi_aspects_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after ac0d2c1. Preview rolled back, apply committed, and the independent checks passed. Book 634 retains two citations and three print copies. Final catalogue: 2,463 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
