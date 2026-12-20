## 2026-12-20 16:20:29 UTC — Inspect the Kerbrat–Braemer pair

- Command: `bash scripts/bash/review_kerbrat_braemer_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 2fc2751, read-only. Same exact title, both authors and Hermann, two citations and one print copy. [ISAE-ENSMA library](https://bibliotheque.ensma.fr/index.php?id=5348&lvl=indexint_see) lists Hermann 1976 and ISBN 9782705658410. Existing author links and source text remain unchanged.

## 2026-12-20 16:20:39 UTC — Verify the Kerbrat–Braemer merge

- Command: `bash scripts/bash/review_kerbrat_braemer_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 2fc2751. Preview rolled back, apply committed, and the independent checks passed. Book 736 retains two citations and one print copy, with the verified 1976 date and ISBN. Final catalogue: 2,464 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
