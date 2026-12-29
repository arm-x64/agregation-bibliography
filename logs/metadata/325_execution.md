# Step 325 · Differential equations

Base for all entries: GitHub work `f935da85c2645e66705c8934b056aa18a6d90952`. Local test only, PostgreSQL 17.12, C.utf8. Commands run from the project root. The runner calls `python3 -B scripts/review/roadmap_differential_equations.py` on `data/drawio/mathematics-roadmap.drawio` before restoring the 324 archive. Each attempt retains its own reports.

## 2026-12-29 18:43:44 UTC · FAILURE

`bash scripts/bash/restore_325_test.sh ../pg/usr/lib/postgresql/17/bin ../review325 --review-only`

Review startup, exit 1. Both arrow directions and ten titles printed, SHA-256 OK. The sandbox denied Unix socket creation (Operation not permitted). Server stopped before restore or SQL. Initial runner preserved in `scripts/tmp/restore_325_socket_attempt.sh`.

## 2026-12-29 18:44:06 UTC · SUCCESS

`bash scripts/bash/restore_325_test.sh ../pg/usr/lib/postgresql/17/bin ../review325b --review-only`

Catalogue review, exit 0. Loopback with SCRAM. Both arrows, ten titles, published checksum, restore, `sql/diagnostics/verify_324_catalogue.sql`, `scripts/tests/324_dependency_cycles.sql` (53 pairs, depth 5) and all 23 `sql/diagnostics/reviewed_catalogue_fingerprints.sql` rows passed. `sql/diagnostics/review_325_editions.sql` returned 134 candidates. Server stopped. No warnings.
