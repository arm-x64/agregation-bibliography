## 2026-12-20 15:17:56 UTC — Audit remaining ISBN-equivalent records

- Test command: `bash scripts/bash/audit_equivalent_isbn_pairs.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS after b151716. The read-only audit found zero pairs of records with the same ISBN prefix after conversion.

## 2026-12-20 15:18:05 UTC — Audit one-sided ISBN candidates

- Test command: `bash scripts/bash/audit_equivalent_isbn_pairs.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" metadata`.
- SUCCESS, read-only. Two title/author/year candidates, of which only Objectif agrégation also supplies the same explicit edition on both records.

## 2026-12-20 15:18:12 UTC — Inspect the Objectif agrégation duplicate

- Test command: `bash scripts/bash/review_objectif_print_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`.
- SUCCESS, read-only. Same ordered authors and explicit second edition. Seven distinct citations, four copies on 1445, no dependencies. [H&K](https://www.h-k.fr/agreg.maths.001OA-ed2) confirms the 2005 edition and ISBN 2914010923.

## 2026-12-20 15:18:25 UTC — Rehearse and apply the Objectif agrégation duplicate merge

- Test command: `bash scripts/bash/review_objectif_print_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after b151716. Preview rolled back, apply committed, and the independent checks passed. Book 1445 has seven citations, four copies and the verified ISBN. Book 1000 is archived. Final catalogue: 2,492 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
