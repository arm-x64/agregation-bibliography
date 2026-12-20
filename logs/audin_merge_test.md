## 2026-12-20 15:36:17 UTC — Inspect the Audin paper pair

- Command: `bash scripts/bash/review_audin_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 4f553da, read-only. Same full French title, author and publisher, two disjoint citations and one copy. [Auxerre library](https://www.bm-auxerre.fr/index.php/notices/geometrie) dates the French edition to 1998; [Springer](https://link.springer.com/book/10.1007/978-3-642-56127-6) explicitly distinguishes the English translation.

## 2026-12-20 15:36:27 UTC — Verify the Audin paper merge

- Command: `bash scripts/bash/review_audin_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 4f553da. Preview rolled back, apply committed, and the independent checks passed. Book 485 has two citations and one copy. Final catalogue: 2,481 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
