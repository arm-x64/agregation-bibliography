## 2026-12-20 15:49:55 UTC — Inspect the Cogis–Robert graph theory pair

- Command: `bash scripts/bash/review_cogis_robert_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after cc982bd, read-only. Same full title, ordered authors and Vuibert, two citations and one print copy. [Publimath](https://publimath.fr/avm03028/) gives the 2003 print edition and EAN 9782711753215.

## 2026-12-20 15:50:05 UTC — Verify the Cogis–Robert merge

- Command: `bash scripts/bash/review_cogis_robert_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after cc982bd. Preview rolled back, apply committed, and the independent checks passed. Book 582 retains two citations and one print copy, with the verified 2003 date and ISBN. Final catalogue: 2,475 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
