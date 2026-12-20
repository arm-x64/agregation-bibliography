## 2026-12-20 15:23:14 UTC — Expand duplicate search to punctuation variants

- Test command: `bash scripts/bash/audit_metadata_duplicate_pairs.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" broader`.
- SUCCESS after c4f29e3, read-only. Found a 2008 El Amrani Fourier candidate with matching title, author and publisher. Undated matches are not presumed to be the same edition.

## 2026-12-20 15:23:18 UTC — Inspect the El Amrani Fourier pair

- Test command: `bash scripts/bash/review_el_amrani_fourier_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS, read-only after c4f29e3. Three disjoint citations; one on 2995 explicitly gives Ellipses and 2008. No holdings or dependencies on either record. [Ellipses](https://www.editions-ellipses.fr/fr/accueil/3908-analyse-de-fourier-dans-les-espaces-fonctionnels-niveau-m1-9782729839031.html) confirms ISBN-13 9782729839031.

## 2026-12-20 15:23:27 UTC — Rehearse and apply the El Amrani Fourier merge

- Test command: `bash scripts/bash/review_el_amrani_fourier_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after c4f29e3. Preview rolled back, apply committed, and the independent checks passed. Book 2995 has three citations and the publisher's ISBN; 998 is archived. Final catalogue: 2,490 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
