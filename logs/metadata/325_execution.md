# Step 325 · Differential equations

Base for all entries: GitHub work `f935da85c2645e66705c8934b056aa18a6d90952`. Local test only, PostgreSQL 17.12, C.utf8. Commands run from the project root. The runner calls `python3 -B scripts/review/roadmap_differential_equations.py` on `data/drawio/mathematics-roadmap.drawio` before restoring the 324 archive. Each attempt retains its own reports.

## 2026-12-29 18:43:44 UTC · FAILURE

`bash scripts/bash/restore_325_test.sh ../pg/usr/lib/postgresql/17/bin ../review325 --review-only`

Review startup, exit 1. Both arrow directions and ten titles printed, SHA-256 OK. The sandbox denied Unix socket creation (Operation not permitted). Server stopped before restore or SQL. Initial runner preserved in `scripts/tmp/restore_325_socket_attempt.sh`.

## 2026-12-29 18:44:06 UTC · SUCCESS

`bash scripts/bash/restore_325_test.sh ../pg/usr/lib/postgresql/17/bin ../review325b --review-only`

Catalogue review, exit 0. Loopback with SCRAM. Both arrows, ten titles, published checksum, restore, `sql/diagnostics/verify_324_catalogue.sql`, `scripts/tests/324_dependency_cycles.sql` (53 pairs, depth 5) and all 23 `sql/diagnostics/reviewed_catalogue_fingerprints.sql` rows passed. `sql/diagnostics/review_325_editions.sql` returned 134 candidates. Server stopped. No warnings.

## 2026-12-29 18:47:14 UTC · SUCCESS

`bash scripts/bash/restore_325_test.sh ../pg/usr/lib/postgresql/17/bin ../test325`

Full replay, exit 0. Same restore and edition checks as above, including the 23 initial fingerprints, 53 pairs and depth 5. Ran `sql/data/325_differential_equations{_preview,,_undo}.sql` (shared 325 apply, prior and dependency includes with 321–324 manifests), `scripts/tests/325_dependency_cycles.sql` and `sql/10_validate_database.sql`. Preview and insertion matched (1105 ← 756 and 2993 ← 1105, both recommended). Combined graph 24 direct, 8 essential, 16 recommended, 68 pairs, depth 6, no cycle. Summary `2310|24|8|2288|3082|0`. Availability counts 563, 1, 1746. All 22 non-dependency fingerprints unchanged. Dependency fingerprint `24|92d447d70342d5400669474584950183`.

Nine intentional psql failures returned status 3 with expected diagnostics. `scripts/tests/325_reject.sql` exercised previous note, edition, ISBN, conflicting pair, disabled trigger and cycle. Duplicate application failed. Both edited and missing rows blocked undo (`scripts/tests/325_undo_fixture.sql`). Full fingerprints matched each pre-refusal state, the published baseline after preview and clean undo, and the independent baseline with `scripts/tests/321_undo_fixture.sql` after replay and undo. Server stopped. No unexpected errors or warnings.
