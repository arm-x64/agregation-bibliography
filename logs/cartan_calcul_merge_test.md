## 2026-12-20 15:49:07 UTC — Inspect the Cartan 1971 French pair

- Command: `bash scripts/bash/review_cartan_calcul_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after cfe5cd6, read-only. Same title, explicitly including 1971 on both citations, same author and Hermann, five copies. [Catalogue SIIDCA-CSUCA](https://catalogosiidca.csuca.org/Record/UCR.000248727/Versions) identifies the French Hermann printing. The English publication is distinct; no ISBN transferred.

## 2026-12-20 15:49:14 UTC — Verify the Cartan 1971 French merge

- Command: `bash scripts/bash/review_cartan_calcul_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after cfe5cd6. Preview rolled back, apply committed, and the independent checks passed. Book 556 retains two citations and five copies, with the original title and 1971 as publication year. Final catalogue: 2,476 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
