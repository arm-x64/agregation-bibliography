## 2026-12-20 16:07:38 UTC — Inspect the Robert Rolland series tome 2 pair

- Command: `bash scripts/bash/review_rolland_series_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 1a8c5f0, read-only. Same explicit tome 2, author and publisher; two citations and one print copy. [Author bibliography](https://cv.hal.science/robert-rolland) confirms Cédic 1979 and ISBN-10 271240713X, and distinguishes tome 1.

## 2026-12-20 16:07:51 UTC — Verify the Rolland tome 2 merge

- Command: `bash scripts/bash/review_rolland_series_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 1a8c5f0. Preview rolled back, apply committed, and the independent checks passed. Book 878 retains two citations and one print copy, with the verified 1979 date and ISBN. Final catalogue: 2,469 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
