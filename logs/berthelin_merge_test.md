## 2026-12-20 15:27:20 UTC — Inspect the Berthelin pair

- Command: `bash scripts/bash/review_berthelin_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after ee78dd6, read-only. Six distinct citations, three copies and no dependencies. [Cassini](https://cassini.fr/85-equations-differentielles.html) confirms Florent Berthelin, 2017, ISBN 9782842252298.

## 2026-12-20 15:27:34 UTC — Verify the Berthelin merge

- Command: `bash scripts/bash/review_berthelin_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after ee78dd6. Preview rolled back, apply committed, and the independent checks passed. Book 1443 has six citations, three copies and the verified ISBN. Final catalogue: 2,486 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
