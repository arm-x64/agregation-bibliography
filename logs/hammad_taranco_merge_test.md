## 2026-12-20 16:43:27 UTC — Inspect the Hammad–Taranco Cujas pair

- Command: `bash scripts/bash/review_hammad_taranco_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 1d1c7d2, read-only. Same exact title, ordered authors and Cujas, two citations and two copies. [The 2006 jury report](https://math.univ-cotedazur.fr/u/bertheli/Page_Web/Agreg/rapport2006.pdf#page=96) and [the later jury report](https://www.devenirenseignant.gouv.fr/media/8945/download#page=81) match. The later report's malformed 987-prefixed number does not establish an ISBN, and neither source establishes a year.

## 2026-12-20 16:43:39 UTC — Verify the Hammad–Taranco Cujas merge

- Command: `bash scripts/bash/review_hammad_taranco_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 1d1c7d2. Preview rolled back, apply committed, and the independent checks passed. Book 713 retains two citations and two print copies, without an inferred ISBN or year. Final catalogue: 2,453 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
