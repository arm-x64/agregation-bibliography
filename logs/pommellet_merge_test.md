## 2026-12-20 15:26:33 UTC — Inspect the Pommellet group

- Command: `bash scripts/bash/review_pommellet_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 84ac129. Four distinct citations and one copy in location 1 (847). No dependencies. [Ellipses](https://www.editions-ellipses.fr/fr/accueil/12835-23486-cours-d-analyse-agregation-de-mathematiques-9782729894160.html) confirms Alain Pommellet, 1994, ISBN 9782729894160; preserve the erroneous André credit in the raw source.

## 2026-12-20 15:26:52 UTC — Verify the Pommellet merge

- Command: `bash scripts/bash/review_pommellet_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 84ac129. Preview rolled back, apply committed, and the independent checks passed. Book 1344 has four citations and one copy. Final catalogue: 2,487 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
