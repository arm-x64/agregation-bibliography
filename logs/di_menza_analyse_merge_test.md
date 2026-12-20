## 2026-12-20 16:41:13 UTC — Inspect the Laurent Di Menza Cassini pair

- Command: `bash scripts/bash/review_di_menza_analyse_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 7c91888, read-only. Same exact title, author and Cassini, three citations and two print copies. A bibliography gives 2009, corroborated by [Cassini](https://cassini.fr/43-analyse-numerique-des-equations-aux-derivees-partielles.html) with ISBN 9782842250737.

## 2026-12-20 16:41:27 UTC — Verify the Di Menza Cassini merge

- Command: `bash scripts/bash/review_di_menza_analyse_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 7c91888. Preview rolled back, apply committed, and the independent checks passed. Book 2039 retains three citations and two print copies. Final catalogue: 2,455 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
