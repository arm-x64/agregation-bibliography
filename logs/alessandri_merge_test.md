## 2026-12-20 15:28:27 UTC — Inspect the Alessandri group

- Command: `bash scripts/bash/review_alessandri_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 66e4456, read-only. Eight disjoint sources, one copy, no dependencies, same author/title/publisher. [Publimath](https://publimath.fr/mcs99006/) gives Dunod 1999 and ISBN-10 2100045563.

## 2026-12-20 15:28:41 UTC — Verify the Alessandri merge

- Command: `bash scripts/bash/review_alessandri_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 66e4456. Preview rolled back, apply committed, and the independent checks passed. Book 1479 has eight citations, one copy, and ISBN 9782100045563 (converted from the ISBN-10). Final catalogue: 2,484 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
