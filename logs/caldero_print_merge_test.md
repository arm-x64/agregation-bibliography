## 2026-12-20 15:15 UTC — Inspect the Caldero–Germoni paper duplicate

- Test command: `bash scripts/bash/review_caldero_print_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" inspect`, with `p` pointing to the scratch PostgreSQL installation.
- SUCCESS, read-only after ef42e28. Three distinct sources, identical ordered authors, no holdings or dependencies for the pair.

## 2026-12-20 15:15:27 UTC — Rehearse and apply the Caldero–Germoni paper merge

- Test command: `bash scripts/bash/review_caldero_print_merge.sh "$p/usr/lib/postgresql/17/bin" "$p/fresh-editorial-replay/cluster" verify`.
- SUCCESS after ef42e28. Preview rolled back, apply committed, and the independent checks passed. Book 1102 retained all three citations; 1002 was archived. Holdings, original source rows, other books, and dependencies were unchanged. Final catalogue: 2,494 books, 3,082 original rows, 3,211 citation links and 564 holdings rows.
