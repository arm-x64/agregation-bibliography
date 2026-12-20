## 2026-12-20 16:19:32 UTC — Inspect the Richard Isaac translation pair

- Command: `bash scripts/bash/review_isaac_probabilites_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 5c685b0, read-only. Same French title and named translator Roger Mansuy, same co-publishers with punctuation variation, two citations and one print copy. [Tizi-Ouzou library](https://www.ummto.dz/fgei/opac-fgei/index.php?id=3660&lvl=author_see) and [Ziguinchor university library](https://www.bibliotheque.uasz.sn/index.php?id=180&lvl=publisher_see) report the same print ISBN 9782711771691 with different years, 2005 and 2006. Preserve both year claims in notes, leave the date field unset, and do not touch English-language records.

## 2026-12-20 16:19:46 UTC — Verify the Isaac French translation merge

- Command: `bash scripts/bash/review_isaac_probabilites_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 5c685b0. Preview rolled back, apply committed, and the independent checks passed. Book 729 retains two citations and one print copy. Print ISBN confirmed; conflicting years retained in notes. Final catalogue: 2,465 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
