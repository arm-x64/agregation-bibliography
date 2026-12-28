
## 2026-12-27 15:13:35 CET (UTC+01) — Read roadmap topics

- Local test, base 70a350398a8ff6af2ea1db4224cb423d040f43a0. Command: `python3 scripts/review/roadmap_analysis_topology.py`.
- SUCCESS (exit 0). 316 vertices, 104 edge cells including connectors without both endpoints. Printed topic arrows and child books for manual edition review.

## 2026-12-27 15:13:42 CET (UTC+01) — Restore isolated test catalogue

- Local test, base 70a350398a8ff6af2ea1db4224cb423d040f43a0. Command: `bash scripts/bash/restore_321_test.sh "$PWD/../pg/usr/lib/postgresql/17/bin" "$PWD/../test321"`.
- FAILURE (exit 1). dump/agregation-enriched-2310-320.dump checksum OK, initdb succeeded. PostgreSQL 17.12 could not create the Unix socket (Operation not permitted). No restore or SQL executed. Retained test321 directory.

## 2026-12-27 15:14:18 CET (UTC+01) — Review English titles and translations on loopback

- Local test, base 70a350398a8ff6af2ea1db4224cb423d040f43a0. Command: `bash scripts/bash/restore_321_test.sh ../pg/usr/lib/postgresql/17/bin ../test321b`.
- SUCCESS (exit 0). PostgreSQL 17.12. SHA-256, restore of dump/agregation-enriched-2310-320.dump, sql/diagnostics/{verify_320_catalogue,reviewed_catalogue_fingerprints,review_321_editions}.sql passed. All 23 fingerprints matched. Several roadmap books have no identified edition. Cluster stopped.

## 2026-12-27 15:14:18 CET (UTC+01) — Filter on two resolved endpoints

- Local test, base 70a350398a8ff6af2ea1db4224cb423d040f43a0. Command: `python3 scripts/review/roadmap_analysis_topology.py`.
- SUCCESS (exit 0). 316 vertices, 101 connections, 3 unbound.

## 2026-12-27 15:14:42 CET (UTC+01) — Review French equivalents

- Local test, base 70a350398a8ff6af2ea1db4224cb423d040f43a0. Command: `bash scripts/bash/restore_321_test.sh ../pg/usr/lib/postgresql/17/bin ../test321c`.
- SUCCESS (exit 0). Repeated SHA-256, restore and sql/diagnostics/{verify_320_catalogue,reviewed_catalogue_fingerprints,review_321_editions}.sql with expanded title selection. 23 fingerprints matched, editions compared by book_id. Cluster stopped.

## 2026-12-27 15:16:46 CET (UTC+01) — Step 321 round trip and negative tests

- Local isolated PostgreSQL 17.12 test, base 7083e1c. Command: `bash scripts/bash/restore_321_test.sh ../pg/usr/lib/postgresql/17/bin ../test321d`.
- SUCCESS (exit 0). Restored checksum-verified dump/agregation-enriched-2310-320.dump. Ran sql/diagnostics/{verify_320_catalogue,reviewed_catalogue_fingerprints,review_321_editions}.sql, sql/data/321_analysis_topology{_preview,,_undo}.sql with 321_apply.inc and 321_dependencies.inc, scripts/tests/321_dependency_cycles.sql and sql/10_validate_database.sql.
- 2,310 books, 6 dependencies (2 essential), 2,303 isolated books, 3,082 imports, no validation anomalies. Preview and undo matched all 23 reference fingerprints. Apply changed only dependency. Self, reverse, mixed and UPDATE cycles rejected. Valid reversal accepted within rollback.
- scripts/tests/321_undo_fixture.sql, apply and undo preserved an unrelated edge. After reapply and scripts/tests/321_edit_fixture.sql, undo intentionally failed ("missing or edited dependency, undo cancelled"). All 23 fingerprints matched the edited state. Cluster stopped.

## 2026-12-27 15:17:25 CET (UTC+01) — Step 321 round trip and negative tests

- Local isolated PostgreSQL 17.12 test, base 6369417. Command: `bash scripts/bash/restore_321_test.sh ../pg/usr/lib/postgresql/17/bin ../test321e`.
- SUCCESS (exit 0). Restored checksum-verified dump/agregation-enriched-2310-320.dump. Ran sql/diagnostics/{verify_320_catalogue,reviewed_catalogue_fingerprints,review_321_editions}.sql, sql/data/321_analysis_topology{_preview,,_undo}.sql with 321_apply.inc and 321_dependencies.inc, scripts/tests/321_dependency_cycles.sql and sql/10_validate_database.sql.
- 2,310 books, 6 dependencies (2 essential), 2,303 isolated books, 3,082 imports, no validation anomalies. Preview and undo matched all 23 reference fingerprints. Apply changed only dependency. Self, reverse, mixed and UPDATE cycles rejected. Valid reversal accepted within rollback.
- scripts/tests/321_undo_fixture.sql, apply and undo preserved an unrelated edge. After reapply and scripts/tests/321_edit_fixture.sql, undo intentionally failed (psql exit 3, "missing or edited dependency, undo cancelled"). All 23 fingerprints matched the edited state. Cluster stopped. scripts/tests/321_reject.sql with wrong_edition=on and off rejected the altered ISBN and a pre-existing path, respectively. Second apply rejected by dependency_pkey. All three expected psql exits were 3. Updated the Taylor note for 453.
