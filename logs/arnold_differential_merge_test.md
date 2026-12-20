## 2026-12-20 15:46:44 UTC — Inspect the Arnold differential equations pair

- Command: `bash scripts/bash/review_arnold_differential_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after beca860, read-only. Same title, author and publisher; two disjoint citations and two print copies. [Université Toulouse III](https://fermi-doc.univ-tlse3.fr/index.php?id=136&lvl=publisher_see) lists the Mir edition in 1980. The catalogue spelling uses the plural; both original citations are kept verbatim.

## 2026-12-20 15:46:54 UTC — Verify the Arnold Mir merge

- Command: `bash scripts/bash/review_arnold_differential_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after beca860. Preview rolled back, apply committed, and the independent checks passed. Book 478 retains two citations and two copies. Final catalogue: 2,479 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
