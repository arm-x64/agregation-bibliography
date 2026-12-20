## 2026-12-20 15:51:06 UTC — Inspect the Jean-Louis Bon reliability pair

- Command: `bash scripts/bash/review_bon_fiabilite_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 2470d0b, read-only. Same exact title, author and Masson, two disjoint citations and one print copy. [Batna 2 university library](https://pmb.univ-batna2.dz/opac_css/index.php?dcote=&id=24&lcote=3&location=7&lvl=section_see&main=&nb_per_page_custom=50&nbr_lignes=1469&nc=0&page=11&plettreaut=&ssub=0) confirms Masson 1995 and ISBN 9782225849923.

## 2026-12-20 15:51:14 UTC — Verify the Bon reliability merge

- Command: `bash scripts/bash/review_bon_fiabilite_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 2470d0b. Preview rolled back, apply committed, and the independent checks passed. Book 525 retains two citations and one print copy, with the verified 1995 date and ISBN. Final catalogue: 2,474 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
