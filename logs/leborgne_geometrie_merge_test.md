## 2026-12-20 16:18:41 UTC — Inspect the Daniel Leborgne pair

- Command: `bash scripts/bash/review_leborgne_geometrie_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 7909fbe, read-only. Same exact title, author and PUF, two citations and three print copies. [BnF](https://catalogue.bnf.fr/ark:/12148/cb36604990g) and [Université de Mostaganem](https://catalogue.univ-mosta.dz/fsei/index.php?lvl=more_results&mode=keyword&tags=ok&user_query=calcul+diff%C3%A9rentiel) confirm the 1982 print work and ISBN 9782130374954.

## 2026-12-20 16:18:50 UTC — Verify the Leborgne PUF merge

- Command: `bash scripts/bash/review_leborgne_geometrie_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 7909fbe. Preview rolled back, apply committed, and the independent checks passed. Book 764 retains two citations and three print copies with the verified 1982 date and ISBN. Final catalogue: 2,466 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
