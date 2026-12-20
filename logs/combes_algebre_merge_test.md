## 2026-12-20 15:54:14 UTC — Inspect the François Combes pair

- Command: `bash scripts/bash/review_combes_algebre_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after d90a376, read-only. Same exact title, author and publisher; eleven distinct citations and one print copy. Three original sources identify 1998. [CST library](https://www.mediatheque-cst.tn/Default/doc/SYRACUSE/32151/algebre-et-geometrie-agregation-capes-licence-maitrise-francois-combes) confirms the 1998 Bréal book.

## 2026-12-20 15:54:30 UTC — Verify the Combes Bréal merge

- Command: `bash scripts/bash/review_combes_algebre_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after d90a376. Preview rolled back, apply committed, and the independent checks passed. Book 1493 retains eleven citations and one print copy. Final catalogue: 2,472 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
