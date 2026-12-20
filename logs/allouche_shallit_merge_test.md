## 2026-12-20 15:29:20 UTC — Inspect candidates with unspecified editions

- Command: `bash scripts/bash/audit_edition_candidates.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" editions`.
- SUCCESS after 610b37f, read-only. Allaire 450/962 are both undated; the author's page confirms two editions (2005 and 2012), so do not merge. Allouche–Shallit 452/2535 share exact title, both authors and Cambridge; the first source identifies a physical copy.

## 2026-12-20 15:29:46 UTC — Inspect the Allouche–Shallit pair

- Command: `bash scripts/bash/review_allouche_shallit_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after 610b37f, read-only. Same title, ordered authors and Cambridge; two distinct citations and one print copy. [Cambridge](https://www.cambridge.org/core/books/automatic-sequences/B092437A099192BA22DE4CF638142558) identifies the 2003 hardback, ISBN 9780521823326, separately from the digital edition.

## 2026-12-20 15:29:57 UTC — Verify the Allouche–Shallit merge

- Command: `bash scripts/bash/review_allouche_shallit_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after 610b37f. Preview rolled back, apply committed, and the independent checks passed. Book 452 has two citations and the unchanged copy, with the verified 2003 hardback ISBN. Final catalogue: 2,483 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
