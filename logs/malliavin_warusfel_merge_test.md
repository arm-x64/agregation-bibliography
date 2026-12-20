## 2026-12-20 16:39:23 UTC — Inspect the Masson Malliavin–Warusfel exercises pair

- Command: `bash scripts/bash/review_malliavin_warusfel_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after ac84f77, read-only. Same exact title including Exercices, ordered authors and Masson, two citations and one print copy. [Jury report](https://www.devenirenseignant.gouv.fr/media/7064/download#page=59) confirms this volume's ISBN 9782225686408. The course is distinct; no year is inferred.

## 2026-12-20 16:39:39 UTC — Verify the Malliavin–Warusfel exercises merge

- Command: `bash scripts/bash/review_malliavin_warusfel_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after ac84f77. Preview rolled back, apply committed, and the independent checks passed. Book 791 retains two citations and one print copy. Final catalogue: 2,457 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
