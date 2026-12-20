## 2026-12-20 15:24:51 UTC — Inspect the Saux Picart pair

- Test command: `bash scripts/bash/review_saux_picart_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 031e1c1, read-only. Same full title, author and publisher, three disjoint citations, no holdings or dependencies. The source on 2879 is undated. [Ellipses](https://www.editions-ellipses.fr/fr/accueil/9188-cours-de-calcul-formel-algorithmes-fondamentaux-9782729899752.html) confirms the 1999 book and ISBN-13.

## 2026-12-20 15:25:01 UTC — Rehearse and apply the Saux Picart merge

- Test command: `bash scripts/bash/review_saux_picart_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 031e1c1. Preview rolled back, apply committed, and the independent checks passed. Book 1373 has three unchanged citations and the publisher's date and ISBN; 2879 is archived. Final catalogue: 2,489 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
