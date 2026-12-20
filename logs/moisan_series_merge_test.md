## 2026-12-20 16:06:14 UTC — Compare original sources for compatible metadata pairs

- Command: `bash scripts/bash/audit_duplicate_provenance.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" provenance`.
- SUCCESS after 28eb242, read-only. No remaining pair in this diagnostic shares a source file, original year, original edition label, or equivalent ISBN in the raw metadata checked. This is not a claim that no duplicates remain; external edition evidence is required.

## 2026-12-20 16:06:38 UTC — Inspect the Moisan–Vernotte–Tosel suites and series pair

- Command: `bash scripts/bash/review_moisan_series_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 28eb242, read-only. Same exact title including the subtopic, same ordered authors and Ellipses, two citations and two print copies. [Ellipses](https://www.editions-ellipses.fr/fr/accueil/12471-analyse-exercices-corriges-de-mathematiques-speciales-suites-et-series-de-fonctions-9782729892937.html) confirms 1992 and ISBN 9782729892937. The separate topologie et séries book is not included.

## 2026-12-20 16:06:57 UTC — Verify the suites and series merge

- Command: `bash scripts/bash/review_moisan_series_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 28eb242. Preview rolled back, apply committed, and the independent checks passed. Book 815 retains two citations and two print copies, with the verified 1992 date and ISBN. Final catalogue: 2,470 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
