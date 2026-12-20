## 2026-12-20 16:28:41 UTC — Inspect the Claudine Robert pair

- Command: `bash scripts/bash/review_robert_statistique_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 13f26e2, read-only. Same full title and subtitle, author and Vuibert, two citations and one print copy. [APMEP's 2003 review](https://www.apmep.fr/Contes-et-decomptes-de-la%2C6867-11385) gives ISBN-10 2711753204 and establishes that the earlier Diderot title is a different edition.

## 2026-12-20 16:28:49 UTC — Verify the Claudine Robert merge

- Command: `bash scripts/bash/review_robert_statistique_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 13f26e2. Preview rolled back, apply committed, and the independent checks passed. Book 877 retains two citations and one print copy. Final catalogue: 2,461 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
