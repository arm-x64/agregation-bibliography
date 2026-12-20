## 2026-12-20 16:31:09 UTC — Inspect the Jean-Michel Ghidaglia pair

- Command: `bash scripts/bash/review_ghidaglia_analyse_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 6e705fb, read-only. Same exact title, author and Springer, two citations and one print copy. [BnF](https://catalogue.bnf.fr/ark:/12148/cb38905737h) identifies the paperback as Springer 1999, ISBN-10 3540640746. No digital record is part of the merge.

## 2026-12-20 16:31:25 UTC — Verify the Ghidaglia Springer merge

- Command: `bash scripts/bash/review_ghidaglia_analyse_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 6e705fb. Preview rolled back, apply committed, and the independent checks passed. Book 680 retains two citations and one print copy. Final catalogue: 2,460 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
