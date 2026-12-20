## 2026-12-20 16:04:34 UTC — Inspect the Blanchard pair and source provenance

- Command: `bash scripts/bash/review_blanchard_corps_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 3ec4173, read-only. Same exact title, author and PUF, two distinct citations and five copies. [CIRM library](https://bibli.cirm-math.fr/ListRecord.htm?list=link&xRecord=19248227280910664090) confirms PUF 1972.
- The book IDs in the two series sampled here are not repeated imports of a single list: one is the 2026 jury report's physical holdings list and the other is a Rennes bibliography archived in 2010. The similar rows still need edition checks; keep Bakhvalov and Allaire separate.

## 2026-12-20 16:04:57 UTC — Verify the Blanchard PUF merge

- Command: `bash scripts/bash/review_blanchard_corps_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 3ec4173. Preview rolled back, apply committed, and the independent checks passed. Book 521 retains two citations and five copies. Final catalogue: 2,471 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
