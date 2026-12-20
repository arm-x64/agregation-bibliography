## 2026-12-20 16:40:22 UTC — Inspect the Albert Tortrat pair

- Command: `bash scripts/bash/review_tortrat_probabilites_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 05d27ef, read-only. Same exact title, author and Masson, two citations and one print copy. [Université de Guelma](https://pmb.univ-guelma.dz/pmbmism/opac_css/index.php?dcote=&id=27&lcote=0&location=1&lvl=section_see&main=&nbr_lignes=4936&nc=0&page=49&plettreaut=&ssub=0) confirms the 1971 print work; no ISBN inferred.

## 2026-12-20 16:40:30 UTC — Verify the Albert Tortrat merge

- Command: `bash scripts/bash/review_tortrat_probabilites_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 05d27ef. Preview rolled back, apply committed, and the independent checks passed. Book 928 retains two citations and one print copy. Final catalogue: 2,456 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
