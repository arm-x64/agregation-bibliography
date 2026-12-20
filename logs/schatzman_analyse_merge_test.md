## 2026-12-20 16:32:37 UTC — Inspect the Michelle Schatzman Dunod pair

- Command: `bash scripts/bash/review_schatzman_analyse_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 286ce44, read-only. Same exact title, author and Dunod; three citations and two print copies. [Dunod](https://www.dunod.com/sciences-techniques/analyse-numerique-une-approche-mathematique) confirms the 2004 second edition and ISBN 9782100487325. The earlier InterÉditions book carries the subtitle *Cours et exercices pour la licence*, as shown in the [contemporaneous publisher advertisement](https://smf.emath.fr/system/files/filepdf/GA50.pdf#page=70). It is not part of this merge.

## 2026-12-20 16:32:51 UTC — Verify the Schatzman Dunod merge

- Command: `bash scripts/bash/review_schatzman_analyse_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 286ce44. Preview rolled back, apply committed, and the independent checks passed. Book 3057 retains three citations and two print copies. Final catalogue: 2,459 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
