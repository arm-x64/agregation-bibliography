## 2026-12-20 15:45:52 UTC — Inspect the Arnaudiès–Delezoide–Fraysse tome 4 pair

- Command: `bash scripts/bash/review_arnaudies_bilineaire_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after a8f4f95, read-only. Same full title including tome 4, ordered authors and Dunod; two disjoint citations and one print copy. [Chlef university library](https://bu.univ-chlef.dz/index.php?id=70&lvl=notice_display) identifies the 1996 Dunod book. Aribaud–Vauthier has multiple editions and was not merged.

## 2026-12-20 15:46:07 UTC — Verify the tome 4 bilinear algebra exercises merge

- Command: `bash scripts/bash/review_arnaudies_bilineaire_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after a8f4f95. Preview rolled back, apply committed, and the independent checks passed. Book 468 has two citations and one copy. Final catalogue: 2,480 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
