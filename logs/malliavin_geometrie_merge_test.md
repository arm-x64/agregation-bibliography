## 2026-12-20 16:33:29 UTC — Inspect the Paul Malliavin pair

- Command: `bash scripts/bash/review_malliavin_geometrie_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after dfbaa08, read-only. Same exact title, author and Hermann, two citations and two print copies. [BnF](https://catalogue.bnf.fr/ark:/12148/cb353943634) and [Université de Sétif](https://catalogue-biblio.univ-setif.dz/opac-science/index.php?id=7529&lvl=notice_display) confirm the 1972 print work and ISBN 9782705656966.

## 2026-12-20 16:33:38 UTC — Verify the Malliavin Hermann merge

- Command: `bash scripts/bash/review_malliavin_geometrie_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after dfbaa08. Preview rolled back, apply committed, and the independent checks passed. Book 792 retains two citations and two print copies. Final catalogue: 2,458 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
