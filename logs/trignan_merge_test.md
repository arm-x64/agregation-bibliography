## 2026-12-20 16:17:59 UTC — Inspect the Jean Trignan pair

- Command: `bash scripts/bash/review_trignan_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 7e7969d, read-only. Same exact title, author and Vuibert, two citations and one print copy. [Publimath](https://publimath.fr/mcs04005/) and [Université de Mostaganem](https://catalogue.univ-mosta.dz/fst/index.php?id=4702&lvl=author_see) corroborate Vuibert 2004 and ISBN 9782711771240. The [2006 jury report](https://perso.univ-rennes1.fr/marie-pierre.lebaud/agint/infos/rapport/2006.pdf#page=104) cites the same title and publisher. No competing edition was identified; citations remain verbatim and no pagination is inferred.

## 2026-12-20 16:18:08 UTC — Verify the Trignan merge

- Command: `bash scripts/bash/review_trignan_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 7e7969d. Preview rolled back, apply committed, and the independent checks passed. Book 930 retains two citations and one print copy, with the verified 2004 date and ISBN. Final catalogue: 2,467 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
