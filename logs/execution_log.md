# Execution log

Append-only. Entries marked **retroactive** were written after the fact, from the
output observed during the session; times are approximate. Git commit at the time of
all entries: `68a0db10d6ee2e5096fafbd939d79b5827ccf849` (all changes uncommitted).
`$env:PGPASSWORD` and `$env:PGCLIENTENCODING='UTF8'` were set in the shell; no secret is recorded here.

---

## 2026-12-15 ~09:40 +01:00 (retroactive) — First test of the schema (inline commands)

- **Purpose:** test the first book-model SQL (`sql/01`–`03`, `04_create_import_staging`, `05_*view`, `07_*`) on scratch databases `agreg_fresh` / `agreg_migr`.
- **Scripts:** executed as inline PowerShell and piped SQL, **not saved** (violates AGENTS.md). The reusable equivalent is `scripts/powershell/test_schema.ps1`.
- **Environment:** test (scratch databases, dropped afterwards). Real database only read via `pg_dump`.
- **Result:** PARTIAL. Revealed a bug in `sql/03_prevent_dependency_cycles.sql` (cycles accepted on INSERT; a `book_depth` query then hung and its backends were terminated with `pg_terminate_backend`). Fixed in the file and rerun successfully. A migration copy loaded 959 rows into 959 books.

## 2026-12-15 ~09:45 +01:00 (retroactive) — Read-only inspection of real data (inline SQL)

- **Purpose:** inspect `bibliographie_agregation_2026.csv` copy counts (`Nombre(s) d'exemplaires`), volume/count alignment, and live table counts.
- **Scripts:** inline `psql -c` / piped SQL, **not saved**. Read-only `SELECT`s on `agregation-bibliography` (environment: development).
- **Result:** SUCCESS (two attempts failed with encoding errors `0x92`/`0x97` from PowerShell character handling, then succeeded). Findings: 449 rows, 414 aligned, 22 mismatched, 13 without count.

## 2026-12-15 ~09:37 +01:00 and ~09:38 +01:00 — `test_schema.ps1` (first version)

- **Script:** `scripts/powershell/test_schema.ps1`
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\test_schema.ps1`
- **Related SQL:** `sql/01`–`03`, `04_create_import_staging`, `05_create_import_book_candidate_view`, `07_create_analysis_views`, `08_validate_database`, `migrations/001_simplify_to_book_model.sql`, `06_load_books_from_import`
- **Environment:** test (scratch databases `agreg_test_fresh_*`, dropped by the script).
- **Result:** 09:37 FAILURE (regex assertion for the forced cycle failed because of CRLF line endings; script bug). 09:38 SUCCESS ("All checks passed", 959 books).

## 2026-12-15 ~10:00 +01:00 (retroactive) — Spot checks on a scratch copy (inline)

- **Purpose:** verify the loader on real data (volume splitting, publishers, statuses) in scratch database `agreg_spot` (migration `001` + `sql/09_load_books_from_import.sql` run on a dump of the real database).
- **Scripts:** the SQL files were saved; the surrounding `pg_dump`/`psql` commands and the verification `SELECT`s were inline, **not saved**.
- **Environment:** test. `agreg_spot` dropped afterwards.
- **Result:** SUCCESS. Row 11 gave 7 volumes with 5, 6, 6, 6, 4, 6, 7 copies; 22 rows `REVIEW_REQUIRED`.

## 2026-12-15 10:10 +01:00 — `test_schema.ps1` (availability and loader version)

- **Script:** `scripts/powershell/test_schema.ps1`
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\test_schema.ps1`
- **Related SQL:** `sql/01`–`10`, `sql/migrations/001_simplify_to_book_model.sql`
- **Environment:** test (scratch databases, dropped by the script; none left over).
- **Result:** SUCCESS. "All checks passed"; migration copy: 1027 books, 517 availability rows, 22 rows to review, from 959 staged rows.

## 2026-12-15 ~10:15 +01:00 (retroactive) — Diagnostics scripts on a scratch copy

- **Purpose:** run every `sql/diagnostics/*.sql` and `sql/10_validate_database.sql` against scratch database `agreg_diag` (restored from a dump of the real database, then migrated and loaded).
- **Scripts:** the SQL files are saved; the PowerShell loop around them was inline, **not saved**.
- **Environment:** test. `agreg_diag` dropped afterwards.
- **Result:** SUCCESS. All scripts exit 0; summary row `1027|0|0|1027|959|22`.

## 2026-12-15 ~10:20 +01:00 (retroactive) — Backup of the real database

- **Script:** executed inline (**not saved at the time**). Reusable equivalent now saved: `scripts/powershell/backup_database.ps1`.
- **Command run:** `pg_dump.exe -U postgres -h localhost agregation-bibliography -f <session-state>\files\agregation-bibliography_before_book_model.sql` (file kept outside the repository).
- **Environment:** production (the real database; read-only operation).
- **Result:** SUCCESS, exit 0, 341097 bytes.

## 2026-12-15 ~10:20 +01:00 (retroactive) — Apply the book model to the real database

- **Scripts:** `sql/migrations/001_simplify_to_book_model.sql`, then `sql/09_load_books_from_import.sql`, then `sql/10_validate_database.sql`, each saved before execution. The `psql` invocations were typed inline; the reusable equivalent is now `scripts/powershell/apply_book_model.ps1`, **not re-run**.
- **Commands run:**
  - `psql -U postgres -h localhost -d agregation-bibliography -X -v ON_ERROR_STOP=1 -f sql\migrations\001_simplify_to_book_model.sql`
  - `psql -U postgres -h localhost -d agregation-bibliography -X -v ON_ERROR_STOP=1 -f sql\09_load_books_from_import.sql`
  - `psql -U postgres -h localhost -d agregation-bibliography -X -v ON_ERROR_STOP=1 -t -A -f sql\10_validate_database.sql`
- **Environment:** production (the real database).
- **Result:** SUCCESS. Migration committed (exit 0). Loader: 937 rows `IMPORTED`, 22 `REVIEW_REQUIRED`. Validation: all problem checks empty; summary `1027|0|0|1027|959|22`; exam-day status AVAILABLE 504, COUNT_UNKNOWN 13, MUST_BUY 510.
- **Remaining:** the 22 `REVIEW_REQUIRED` rows must be fixed by hand.
