## 2026-12-20 16:27:44 UTC — Inspect the Jean Genet course pair

- Command: `bash scripts/bash/review_genet_mesure_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 7f3225b, read-only. Same exact title, sole author and Vuibert, two citations and two print copies. [The digitized 1976 course](https://books.google.com/books/about/Mesure_et_int%C3%A9gration_Cours_et_exercise.html?id=zTXvAAAAMAAJ) and its catalogue metadata identify ISBN 9782711722044. The 115-exercise book by Arino, Genet and Delode is a separate work and remains unchanged.

## 2026-12-20 16:27:57 UTC — Verify the Genet Vuibert merge

- Command: `bash scripts/bash/review_genet_mesure_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 7f3225b. Preview rolled back, apply committed, and the independent checks passed. Book 679 retains two citations and two print copies. Final catalogue: 2,462 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
