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

---

## 2026-12-15 10:54 +01:00 — Check README local links

- **Purpose:** after fixing the README links to the moved `data/` folders (`data/csv`, `data/drawio`, `data/md`, `data/svg`), verify that every local link resolves. A first inline run of the same check (~10:53, not saved, same result) preceded this saved script.
- **Script:** `scripts/powershell/check_readme_links.ps1`
- **Command:** `.\scripts\powershell\check_readme_links.ps1`
- **Related files:** `README.md`
- **Environment:** development (read-only, no database access).
- **Result:** SUCCESS, exit 0. "All 16 local links resolve."
- **Git commit (HEAD):** `24ff7a38f7cdbbf9acb319ca28b383f220a27510` (README and the new script uncommitted).

---

## 2026-12-15 11:01 +01:00 — Store the exam center address (real database)

- **Purpose:** add `address` and `phone` to `location` and record the address of the exam center (Lycée Kléber, Strasbourg).
- **Scripts:** `sql/migrations/002_add_location_address.sql`, then `sql/data/01_set_exam_center_address.sql`, both saved and reviewed before execution, run through `scripts/powershell/run_sql.ps1`.
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\run_sql.ps1 sql\migrations\002_add_location_address.sql, sql\data\01_set_exam_center_address.sql`
- **Environment:** production (the real database `agregation-bibliography`). No backup taken: the change is additive (`ADD COLUMN IF NOT EXISTS`) plus one `UPDATE` of one row.
- **Result:** SUCCESS, exit 0. `ALTER TABLE`; `UPDATE 1`; the exam-center row now has the four-line address and phone `03 88 14 31 00`.
- **Git commit (HEAD):** `24ff7a38f7cdbbf9acb319ca28b383f220a27510` (changes uncommitted).

---

## 2026-12-15 11:02 +01:00 — `test_schema.ps1` after the address change

- **Script:** `scripts/powershell/test_schema.ps1` (updated: new address check; migration test now skips itself when the source database is already migrated).
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\test_schema.ps1`
- **Related SQL:** `sql/01`–`10` on a fresh scratch database (including the new `address`/`phone` columns in `04`).
- **Environment:** test (scratch database, dropped by the script; none left over). The real database was only read (one `to_regclass` query).
- **Result:** SUCCESS, "All checks passed". WARNING: the migration test was skipped because `agregation-bibliography` is already migrated, so migration `001` is no longer exercised by this script.
- **Git commit (HEAD):** `24ff7a38f7cdbbf9acb319ca28b383f220a27510` (changes uncommitted).

---

## 2026-12-15 11:10 +01:00 — `test_schema.ps1` with exams (migration 003 on a copy)

- **Script:** `scripts/powershell/test_schema.ps1` (updated: per-exam availability tests, second exam, migration test now chooses 001 or 003 from the state of the source database).
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\test_schema.ps1`
- **Related SQL:** `sql/01`–`10` (fresh scratch database), `sql/migrations/003_add_exam.sql` (on a restored dump of the real database).
- **Environment:** test (scratch databases, dropped by the script; none left over). The real database was only read (`pg_dump` and one state query).
- **Result:** SUCCESS, "All checks passed". Migration test ran in state `before_exam`: copy ended with 1027 books, 517 availability rows, 22 rows to review, 1027 rows in `book_access`.
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:10 +01:00 — Backup of the real database before migration 003

- **Script:** `scripts/powershell/backup_database.ps1`
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\backup_database.ps1 -OutputFile <session-state>\files\agregation-bibliography_before_exam.sql` (file kept outside the repository)
- **Environment:** production (read-only operation).
- **Result:** SUCCESS, exit 0, 484403 bytes.

---

## 2026-12-15 11:10 +01:00 — Apply migration 003 (exams) to the real database

- **Scripts:** `sql/migrations/003_add_exam.sql` (which includes `sql/08_create_availability_views.sql`), then `sql/10_validate_database.sql`; saved and reviewed before execution, run through `scripts/powershell/run_sql.ps1`.
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\run_sql.ps1 sql\migrations\003_add_exam.sql, sql\10_validate_database.sql`
- **Environment:** production (the real database `agregation-bibliography`); backup taken just before (entry above).
- **Result:** SUCCESS, exit 0. Migration committed (`CREATE TABLE exam`, exam `Mathematics` created, existing exam center attached, index replaced, views recreated). Validation: every problem check empty; no exam without a center; Mathematics: AVAILABLE 504, COUNT_UNKNOWN 13, MUST_BUY 510 (unchanged); summary `1027|0|0|1027|959|22`.
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:11 +01:00 — Final checks after the exam change

- **Scripts:** `scripts/powershell/check_readme_links.ps1` and `scripts/powershell/test_schema.ps1`, after the documentation updates (README, design doc, comment in `001_simplify_to_book_model.sql`).
- **Commands:** `.\scripts\powershell\check_readme_links.ps1`; `$env:PGPASSWORD='...'; .\scripts\powershell\test_schema.ps1`
- **Environment:** test (scratch database, dropped; none left over); no database change on the real database.
- **Result:** SUCCESS. 16 local README links resolve; "All checks passed". The migration test was skipped with a warning because the real database is now up to date.
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:15 +01:00 — Store backups in the repository (`backups/`)

- **Purpose:** keep database backups in the repo (user's decision) instead of the session folder; `.gitattributes` rule `backups/*.sql -text` stores them byte-for-byte (git has `core.autocrlf=true`).
- **Scripts:** `scripts/powershell/copy_backups_to_repo.ps1` (new) and `scripts/powershell/backup_database.ps1` (updated: defaults to `backups/<database>_<timestamp>.sql`), saved before execution.
- **Commands:**
  - `.\scripts\powershell\copy_backups_to_repo.ps1` (the command was first echoed as a string by mistake; the script itself ran once)
  - `$env:PGPASSWORD='...'; .\scripts\powershell\backup_database.ps1`
- **Environment:** production for the backup (read-only `pg_dump`); the copy is local files only.
- **Result:** SUCCESS, both exit 0.
  - Copied with SHA-256 verification: `agregation-bibliography_before_book_model.sql` (341097 bytes), `agregation-bibliography_before_exam.sql` (484403 bytes). Originals left in the session folder.
  - New backup of the current state: `backups/agregation-bibliography_20261215_111500.sql` (486221 bytes).
  - Checked that the dumps contain no credentials (only matches: a book title containing "secrets").
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (nothing committed yet).

---

## 2026-12-15 11:15 +01:00 — README link check after adding the Backups section

- **Script:** `scripts/powershell/check_readme_links.ps1`; **command:** `.\scripts\powershell\check_readme_links.ps1`
- **Environment:** development (read-only, no database access).
- **Result:** SUCCESS, exit 0. "All 17 local links resolve."
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:18 +01:00 — Review the 22 flagged rows (read-only)

- **Purpose:** read the 22 `REVIEW_REQUIRED` rows with their OCR text before writing the fix.
- **Script:** `sql/diagnostics/review_import_mismatches.sql` (edited first to display in expanded mode, `\x on`), via `scripts/powershell/run_sql.ps1`.
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\run_sql.ps1 sql\diagnostics\review_import_mismatches.sql` (run three times: a first run with the old table layout was unreadable, a second one printed to the console only, a third saved the output to the gitignored `tmp\review_flagged.txt`).
- **Environment:** production (read-only `SELECT`).
- **Result:** SUCCESS, exit 0, 22 rows (21 rows hold 2 merged books each; row 406 holds 17).
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:21 +01:00 — `test_schema.ps1` with the flagged-row fix test

- **Script:** `scripts/powershell/test_schema.ps1` (updated: tests `sql/data/02_fix_flagged_import_rows.sql` on a restored copy of the real database; skipped automatically once no row is flagged). A first draft expected 27 copies for row 406; the correct figure from the OCR is 24 (assertion corrected before the first run).
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\test_schema.ps1`
- **Environment:** test (scratch databases, dropped by the script; none left over). The real database was only read.
- **Result:** SUCCESS, "All checks passed". On the copy: 0 rows left `REVIEW_REQUIRED`, 59 books created, each with copies at the exam center, from the 22 rows; row 406 gave 17 books / 24 copies; a second run changed nothing.
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:21 +01:00 — Backup before fixing the flagged rows

- **Script:** `scripts/powershell/backup_database.ps1`; **command:** `$env:PGPASSWORD='...'; .\scripts\powershell\backup_database.ps1`
- **Environment:** production (read-only `pg_dump`).
- **Result:** SUCCESS, exit 0. `backups/agregation-bibliography_20261215_112140.sql`, 486221 bytes (same size as the 11:15 backup, since the data had not changed; the two are redundant).

---

## 2026-12-15 11:22 +01:00 — Fix the 22 flagged rows (real database)

- **Scripts:** `sql/data/02_fix_flagged_import_rows.sql`, then `sql/10_validate_database.sql`; saved and reviewed before execution, tested on a copy first (entry above), run through `scripts/powershell/run_sql.ps1`.
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\run_sql.ps1 sql\data\02_fix_flagged_import_rows.sql, sql\10_validate_database.sql`
- **Environment:** production (the real database `agregation-bibliography`); backup taken just before.
- **Result:** SUCCESS, exit 0. `INSERT 0 59`, `COMMIT`. Rows: 937 `IMPORTED`, 22 `REVIEWED`, 0 flagged. 14 of the new books have a note "Check the PDF" (author and/or publisher missing in the OCR text). Validation: every problem check empty; summary `1086|0|0|1086|959|0`; Mathematics: AVAILABLE 563, COUNT_UNKNOWN 13, MUST_BUY 510.
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:22 +01:00 — README link check after the design doc update

- **Script:** `scripts/powershell/check_readme_links.ps1`; **command:** `.\scripts\powershell\check_readme_links.ps1`
- **Environment:** development (read-only, no database access).
- **Result:** SUCCESS, exit 0, "All 17 local links resolve". Afterwards the temporary output file `tmp\review_flagged.txt` (gitignored, produced by the 11:18 diagnostic run) was deleted; it only held output that the diagnostic can regenerate.
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:34 +01:00 — Search the source PDFs for the 14 books marked "Check the PDF"

- **Purpose:** find the missing authors and publishers in the original library list (jury report `data/original/pdf/agreg.org_data_uploads_rapports_rapport_2026.pdf`, pages 158–187).
- **Script:** `scripts/python/search_pdf.py` (new; matches ignoring case, accents, spaces and punctuation; uses `pypdf`).
- **Commands (three runs; `pypdf` supplied on the fly, the project's dependencies are not changed):**
  - `uv run --with pypdf python scripts/python/search_pdf.py <pdf> --info` for each of the three PDFs in `data/original/pdf/`
  - `uv run --with pypdf python scripts/python/search_pdf.py data\original\pdf\agreg.org_data_uploads_rapports_rapport_2026.pdf <14 titles> --context 3`
  - the same with `KONNINCK Modulo CORTELLA --context 7` to settle the ambiguous row 136
- **Environment:** development (read-only; output in the gitignored `tmp\pdf_search*.txt`). No database access.
- **Result:** SUCCESS, exit 0. All 14 books found; row 136's second book is DELCOURT J. (Dunod, page 164), because the extraction merged the end of page 163 with the first entry of page 164.
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:37 +01:00 — `test_schema.ps1` with the PDF completion test

- **Script:** `scripts/powershell/test_schema.ps1` (updated: tests `sql/data/03_complete_book_details_from_pdf.sql` on a restored copy of the real database; skipped automatically once no book is marked "Check the PDF").
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\test_schema.ps1`
- **Environment:** test (scratch databases, dropped by the script; none left over). The real database was only read.
- **Result:** SUCCESS, "All checks passed". On the copy: 0 books left to check, 14 books completed, row 136 resolved to DELCOURT J./Dunod, availability rows unchanged, second run changed nothing.
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:37 +01:00 — Backup before completing the 14 books

- **Script:** `scripts/powershell/backup_database.ps1`; **command:** `$env:PGPASSWORD='...'; .\scripts\powershell\backup_database.ps1`
- **Environment:** production (read-only `pg_dump`).
- **Result:** SUCCESS, exit 0. `backups/agregation-bibliography_20261215_113720.sql`, 496570 bytes (state after the flagged-row fix).

---

## 2026-12-15 11:39 +01:00 — Complete the 14 books from the PDF (real database)

- **Script:** `sql/data/03_complete_book_details_from_pdf.sql`, saved and reviewed before execution, tested on a copy first (11:37 entry), run through `scripts/powershell/run_sql.ps1`.
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\run_sql.ps1 sql\data\03_complete_book_details_from_pdf.sql`
- **Environment:** production (the real database `agregation-bibliography`); backup taken just before.
- **Result:** SUCCESS, exit 0. `INSERT 0 14` into the temporary table, `NOTICE: 14 books completed`, `COMMIT`. 0 books still marked "Check the PDF". Book ids 1031–1086 (14 books) now have author, publisher and a note giving the PDF page.
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 11:39 +01:00 — README link check after the design doc update

- **Script:** `scripts/powershell/check_readme_links.ps1`; **command:** `.\scripts\powershell\check_readme_links.ps1`
- **Environment:** development (read-only, no database access).
- **Result:** SUCCESS, exit 0, "All 17 local links resolve". The temporary outputs `tmp\pdf_search.txt` and `tmp\pdf_search2.txt` (gitignored, from the 11:34 PDF searches) were deleted; the searches can be re-run.
- **Git commit (HEAD):** `e070964b3d2ea25ecfaafd0965c524e601471905` (changes uncommitted).

---

## 2026-12-15 14:06 +00:00 — Isolated fresh-schema test

- **Script:** `scripts/powershell/test_schema.ps1`; uses `sql/01_create_book.sql` through `sql/08_create_availability_views.sql`.
- **Command:** `env PATH="<test-workspace>/postgresql/usr/lib/postgresql/16/bin:$PATH" LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu PGPORT=25439 PGPASSWORD=<redacted> <session-state>/files/tools/powershell/pwsh -NoLogo -NoProfile -File scripts/powershell/test_schema.ps1 -PgHost <test-workspace> -User postgres -SkipMigration`
- **Environment:** test, isolated PostgreSQL 16 cluster with private Unix socket and scratch database.
- **Result:** FAILURE, exit 1. Schema installation and cycle checks passed; the study-order query failed because the PostgreSQL JIT library could not find `libLLVM-17.so.1`. The migration and later checks did not run.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:07 +00:00 — Isolated fresh-schema test with JIT disabled

- **Script:** `scripts/powershell/test_schema.ps1`; uses `sql/01`–`10`.
- **Command:** `env PATH="<test-workspace>/postgresql/usr/lib/postgresql/16/bin:$PATH" LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu PGPORT=25439 PGOPTIONS='-c jit=off' PGPASSWORD=<redacted> <session-state>/files/tools/powershell/pwsh -NoLogo -NoProfile -File scripts/powershell/test_schema.ps1 -PgHost <test-workspace> -User postgres -SkipMigration`
- **Environment:** test, isolated PostgreSQL 16 cluster with private Unix socket and scratch database; migration test explicitly skipped.
- **Result:** SUCCESS, exit 0. Fresh schema, cycle detection, availability, loader, ISBN and year handling, and validation checks passed.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:08 +00:00 — README link check

- **Script:** `scripts/powershell/check_readme_links.ps1`.
- **Command:** `<session-state>/files/tools/powershell/pwsh -NoLogo -NoProfile -File scripts/powershell/check_readme_links.ps1`
- **Environment:** test, read-only.
- **Result:** SUCCESS, exit 0. All 17 local README links resolve.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:09 +00:00 — Create legacy schema for migration test

- **Scripts:** base-branch `sql/01_create_work_and_edition.sql`, `02_create_author_and_publisher.sql`, `03_create_subject.sql`, `04_create_physical_copy.sql`, `05_create_dependencies.sql`, `06_prevent_dependency_cycles.sql`, `08_create_import_staging.sql`, `10_create_import_field_mapping.sql`, `11_populate_import_field_mapping.sql`, and `13_create_import_edition_candidate_view.sql`, from a separate worktree of `fbffd1d`.
- **Command:** `env LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu PGHOST=<test-workspace> PGPORT=25439 PGUSER=postgres PGOPTIONS='-c jit=off' <test-workspace>/postgresql/usr/lib/postgresql/16/bin/psql -X -v ON_ERROR_STOP=1 -d agregation_bibliography -f <test-workspace>/sql/01_create_work_and_edition.sql -f <test-workspace>/sql/02_create_author_and_publisher.sql -f <test-workspace>/sql/03_create_subject.sql -f <test-workspace>/sql/04_create_physical_copy.sql -f <test-workspace>/sql/05_create_dependencies.sql -f <test-workspace>/sql/06_prevent_dependency_cycles.sql -f <test-workspace>/sql/08_create_import_staging.sql -f <test-workspace>/sql/10_create_import_field_mapping.sql -f <test-workspace>/sql/11_populate_import_field_mapping.sql -f <test-workspace>/sql/13_create_import_edition_candidate_view.sql`
- **Environment:** test, isolated PostgreSQL 16 cluster and legacy database.
- **Result:** SUCCESS, exit 0. Legacy tables, sample catalogue data, staging, field mappings and candidate view created.
- **Git commit (HEAD):** `797fae5` (changes uncommitted); legacy scripts from `fbffd1d`.

---

## 2026-12-15 14:09 +00:00 — CSV import dependency check

- **Script:** `scripts/python/import_csv.py`; input `data/csv/agreg_skyhost_eu_bibliographie.csv`.
- **Command:** `env LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu DATABASE_URL='host=<test-workspace> port=25439 dbname=agregation_bibliography user=postgres' python3 scripts/python/import_csv.py data/csv/agreg_skyhost_eu_bibliographie.csv`
- **Environment:** test, isolated PostgreSQL 16 cluster.
- **Result:** FAILURE, exit 1. Python dependency `psycopg` was missing; no rows were imported.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:10 +00:00 — CSV import with locally installed driver

- **Script:** `scripts/python/import_csv.py`; input `data/csv/agreg_skyhost_eu_bibliographie.csv`.
- **Command:** `env PYTHONPATH=<session-state>/files/tools/python LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu DATABASE_URL='host=<test-workspace> port=25439 dbname=agregation_bibliography user=postgres' python3 scripts/python/import_csv.py data/csv/agreg_skyhost_eu_bibliographie.csv`
- **Environment:** test, isolated PostgreSQL 16 cluster.
- **Result:** FAILURE, exit 1. The pure-Python driver could not locate its `libpq` wrapper; no rows were imported.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:10 +00:00 — CSV import into legacy staging

- **Script:** `scripts/python/import_csv.py`; input `data/csv/agreg_skyhost_eu_bibliographie.csv`.
- **Command:** `env PYTHONPATH=<session-state>/files/tools/python LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu DATABASE_URL='host=<test-workspace> port=25439 dbname=agregation_bibliography user=postgres' python3 scripts/python/import_csv.py data/csv/agreg_skyhost_eu_bibliographie.csv`
- **Environment:** test, isolated PostgreSQL 16 cluster with local psycopg binary wrapper.
- **Result:** SUCCESS, exit 0. Imported 30 staged rows in batch `9451ef90-7904-49c0-bff1-ae86473a3f7d`.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:11 +00:00 — Full schema and legacy migration suite

- **Script:** `scripts/powershell/test_schema.ps1`; uses `sql/01`–`10` and `sql/migrations/001_simplify_to_book_model.sql`.
- **Command:** `env PATH="<test-workspace>/postgresql/usr/lib/postgresql/16/bin:$PATH" LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu PGPORT=25439 PGOPTIONS='-c jit=off' PGPASSWORD=<redacted> <session-state>/files/tools/powershell/pwsh -NoLogo -NoProfile -File scripts/powershell/test_schema.ps1 -PgHost <test-workspace> -User postgres`
- **Environment:** test, isolated PostgreSQL 16 cluster; migration ran on a dump of the isolated legacy database containing 30 staged rows.
- **Result:** SUCCESS, exit 0. All fresh-schema and loader checks passed; migration `001` succeeded and produced 30 books from 30 staged rows with none pending.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:11 +00:00 — Isolated backup script test

- **Script:** `scripts/powershell/backup_database.ps1`.
- **Command:** `env PATH="<test-workspace>/postgresql/usr/lib/postgresql/16/bin:$PATH" LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu PGPORT=25439 PGOPTIONS='-c jit=off' PGPASSWORD=<redacted> <session-state>/files/tools/powershell/pwsh -NoLogo -NoProfile -File scripts/powershell/backup_database.ps1 -PgHost <test-workspace> -User postgres -OutputFile <test-workspace>/legacy_test_backup.sql`
- **Environment:** test, isolated PostgreSQL 16 cluster.
- **Result:** SUCCESS, exit 0. Wrote a 35,694-byte legacy database dump outside the repository.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:12 +00:00 — Isolated migration wrapper test

- **Script:** `scripts/powershell/apply_book_model.ps1`; runs `sql/migrations/001_simplify_to_book_model.sql`, `sql/09_load_books_from_import.sql` and `sql/10_validate_database.sql`.
- **Command:** `env PATH="<test-workspace>/postgresql/usr/lib/postgresql/16/bin:$PATH" LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu PGPORT=25439 PGOPTIONS='-c jit=off' PGPASSWORD=<redacted> <session-state>/files/tools/powershell/pwsh -NoLogo -NoProfile -File scripts/powershell/apply_book_model.ps1 -PgHost <test-workspace> -User postgres`
- **Environment:** test, isolated PostgreSQL 16 cluster, isolated legacy database backed up immediately before execution.
- **Result:** SUCCESS, exit 0. Migration, loader and validation ran; 30 staged rows produced 30 books and zero pending rows.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:12 +00:00 — Isolated SQL wrapper test

- **Script:** `scripts/powershell/run_sql.ps1`; runs `sql/diagnostics/review_import_mismatches.sql`.
- **Command:** `env PATH="<test-workspace>/postgresql/usr/lib/postgresql/16/bin:$PATH" LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu PGPORT=25439 PGOPTIONS='-c jit=off' PGPASSWORD=<redacted> <session-state>/files/tools/powershell/pwsh -NoLogo -NoProfile -File scripts/powershell/run_sql.ps1 sql/diagnostics/review_import_mismatches.sql -PgHost <test-workspace> -User postgres`
- **Environment:** test, isolated PostgreSQL 16 cluster.
- **Result:** SUCCESS, exit 0. The diagnostic ran and returned zero rows requiring review.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:13 +00:00 — Create pre-exam schema for migration test

- **Scripts:** `sql/01_create_book.sql` through `sql/08_create_availability_views.sql` from a separate worktree of `e070964`.
- **Command:** `env LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu PGHOST=<test-workspace> PGPORT=25439 PGUSER=postgres PGOPTIONS='-c jit=off' <test-workspace>/postgresql/usr/lib/postgresql/16/bin/psql -X -v ON_ERROR_STOP=1 -d agregation_before_exam -f <test-workspace>/sql/01_create_book.sql -f <test-workspace>/sql/02_create_dependency.sql -f <test-workspace>/sql/03_prevent_dependency_cycles.sql -f <test-workspace>/sql/04_create_location_and_availability.sql -f <test-workspace>/sql/05_create_import_staging.sql -f <test-workspace>/sql/06_create_import_book_candidate_view.sql -f <test-workspace>/sql/07_create_analysis_views.sql -f <test-workspace>/sql/08_create_availability_views.sql`
- **Environment:** test, isolated PostgreSQL 16 cluster and pre-exam database.
- **Result:** SUCCESS, exit 0. Historical book schema, staging tables, locations and views created.
- **Git commit (HEAD):** `797fae5` (changes uncommitted); historical scripts from `e070964`.

---

## 2026-12-15 14:13 +00:00 — Full schema and pre-exam migration suite

- **Script:** `scripts/powershell/test_schema.ps1`; uses `sql/01`–`10` and `sql/migrations/003_add_exam.sql`.
- **Command:** `env PATH="<test-workspace>/postgresql/usr/lib/postgresql/16/bin:$PATH" LD_LIBRARY_PATH=<test-workspace>/postgresql/usr/lib/x86_64-linux-gnu PGPORT=25439 PGOPTIONS='-c jit=off' PGPASSWORD=<redacted> <session-state>/files/tools/powershell/pwsh -NoLogo -NoProfile -File scripts/powershell/test_schema.ps1 -PgHost <test-workspace> -User postgres -SourceDatabase agregation_before_exam`
- **Environment:** test, isolated PostgreSQL 16 cluster; migration ran on a dump of an empty historical pre-exam database.
- **Result:** SUCCESS, exit 0. Fresh-schema and loader checks passed; migration `003` attached the existing exam center to Mathematics and rejected a second center.
- **Git commit (HEAD):** `797fae5` (changes uncommitted).

---

## 2026-12-15 14:31 +00:00 — README links after backup removal

- **Script:** `scripts/powershell/check_readme_links.ps1`.
- **Command:** `env PATH="<session-state>/files/tools/powershell:$PATH" pwsh -NoLogo -NoProfile -File scripts/powershell/check_readme_links.ps1` (session path redacted).
- **Environment:** test, read-only.
- **Result:** SUCCESS, exit 0. All 16 local README links resolve.
- **Git commit (HEAD):** `88d21f8` (changes uncommitted).

---

## 2026-12-15 14:40 +00:00 — Build standalone development image

- **Script:** `Dockerfile`; dependencies `pyproject.toml`, `uv.lock`, and `sql/01`–`08`.
- **Command:** `docker build --progress=plain -t agregation-bibliography-session-test:local .`
- **Environment:** test, isolated Docker image build.
- **Result:** SUCCESS, exit 0. The image was built with PostgreSQL 16, PowerShell, uv, and the locked Python dependencies. Warning: the PostgreSQL APT repository could not be resolved; Debian package installation succeeded.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:40 +00:00 — Container startup and schema readiness

- **Scripts:** `sql/01`–`08` via PostgreSQL's image entrypoint; `.devcontainer/wait-for-database.sh`.
- **Commands:** `docker run -d --name agregation-bibliography-container-test-<id> --network none -e POSTGRES_HOST_AUTH_METHOD=trust --mount source=agregation-bibliography-data-test-<id>,target=/var/lib/postgresql/data,type=volume agregation-bibliography-session-test:local`; `docker exec agregation-bibliography-container-test-<id> bash .devcontainer/wait-for-database.sh` (test resource identifiers redacted).
- **Environment:** test, isolated container and dedicated Docker volume.
- **Result:** SUCCESS, exit 0. PostgreSQL started and the bibliography schema readiness check passed.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:41 +00:00 — SQL suite inside the development image

- **Script:** `scripts/powershell/test_schema.ps1`; uses `sql/01`–`10`.
- **Command:** `docker exec -e PGPASSWORD=<placeholder> agregation-bibliography-container-test-<id> pwsh -NoLogo -NoProfile -File scripts/powershell/test_schema.ps1 -PgHost /var/run/postgresql -User postgres -SkipMigration` (test resource identifier and unused password placeholder redacted).
- **Environment:** test, isolated container; migration test explicitly skipped.
- **Result:** SUCCESS, exit 0. Fresh-schema, graph, availability, loader and database-validation checks passed.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:41 +00:00 — CSV import inside the development image

- **Script:** `scripts/python/import_csv.py`; input `data/csv/agreg_skyhost_eu_bibliographie.csv`.
- **Command:** `docker exec agregation-bibliography-container-test-<id> uv run --locked python scripts/python/import_csv.py data/csv/agreg_skyhost_eu_bibliographie.csv` (test resource identifier redacted).
- **Environment:** test, isolated container without network access.
- **Result:** SUCCESS, exit 0. Imported 30 staged rows.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:42 +00:00 — Load books inside the development image

- **Script:** `sql/09_load_books_from_import.sql`.
- **Command:** `docker exec agregation-bibliography-container-test-<id> psql -v ON_ERROR_STOP=1 -f sql/09_load_books_from_import.sql` (test resource identifier redacted).
- **Environment:** test, isolated container and dedicated volume.
- **Result:** SUCCESS, exit 0. Processed 30 staged rows and marked all 30 imported.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:42 +00:00 — Container restart and readiness

- **Script:** `.devcontainer/wait-for-database.sh`.
- **Command:** `docker restart agregation-bibliography-container-test-<id> && docker exec agregation-bibliography-container-test-<id> bash .devcontainer/wait-for-database.sh` (test resource identifier redacted).
- **Environment:** test, isolated container and dedicated volume.
- **Result:** SUCCESS, exit 0. The restarted database and schema became ready.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:42 +00:00 — Validate persisted container data

- **Script:** `sql/10_validate_database.sql`.
- **Command:** `docker exec agregation-bibliography-container-test-<id> psql -v ON_ERROR_STOP=1 -f sql/10_validate_database.sql` (test resource identifier redacted).
- **Environment:** test, isolated container after restart.
- **Result:** SUCCESS, exit 0. The database retained 30 books and 30 staged rows, with none left to handle.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:43 +00:00 — Build final development image

- **Script:** `Dockerfile`; dependencies `pyproject.toml`, `uv.lock`, and `sql/01`–`08`.
- **Command:** `docker build --quiet -t agregation-bibliography-session-test:local .`
- **Environment:** test, isolated Docker image build.
- **Result:** SUCCESS, exit 0. Built the image with Python 3.14 and the locked dependencies.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:43 +00:00 — Rebuild with persisted volume and workspace mount

- **Script:** `.devcontainer/wait-for-database.sh`.
- **Commands:** `docker stop agregation-bibliography-container-test-<id>`; `docker run -d --name agregation-bibliography-container-test-v2-<id> --network none -e POSTGRES_HOST_AUTH_METHOD=trust --mount source=agregation-bibliography-data-test-<id>,target=/var/lib/postgresql/data,type=volume --mount type=bind,source=<checkout>,target=/workspaces/agregation-bibliography --workdir /workspaces/agregation-bibliography agregation-bibliography-session-test:local`; `docker exec agregation-bibliography-container-test-v2-<id> bash .devcontainer/wait-for-database.sh` (test resource identifiers and checkout path redacted).
- **Environment:** test, isolated container, mounted workspace and existing dedicated volume.
- **Result:** SUCCESS, exit 0. The final image restarted against the existing volume and the workspace readiness command passed.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:43 +00:00 — Validate data after container recreation

- **Script:** `sql/10_validate_database.sql`.
- **Command:** `docker exec agregation-bibliography-container-test-v2-<id> psql -v ON_ERROR_STOP=1 -f sql/10_validate_database.sql` (test resource identifier redacted).
- **Environment:** test, isolated container recreated with the existing dedicated volume.
- **Result:** SUCCESS, exit 0. The recreated container retained 30 books and 30 staged rows, with none left to handle.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:44 +00:00 — Standalone image startup

- **Scripts:** `sql/01`–`08` via PostgreSQL's image entrypoint; `.devcontainer/wait-for-database.sh`.
- **Commands:** `docker run -d --name agregation-bibliography-standalone-test-<id> --network none -e POSTGRES_PASSWORD=<placeholder> --mount source=agregation-bibliography-standalone-data-<id>,target=/var/lib/postgresql/data,type=volume agregation-bibliography-session-test:local`; `docker exec agregation-bibliography-standalone-test-<id> bash .devcontainer/wait-for-database.sh` (test resource identifiers and password placeholder redacted).
- **Environment:** test, isolated standalone container and dedicated volume.
- **Result:** SUCCESS, exit 0. PostgreSQL initialized a new database and the schema readiness check passed.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:45 +00:00 — Python package-manager probe

- **Command:** `docker exec agregation-bibliography-container-test-v2-<id> uv run --locked python -m pip --version` (test resource identifier redacted).
- **Environment:** test, isolated development container.
- **Result:** FAILURE, exit 1. The uv-managed virtual environment does not include pip; the repository uses uv for dependency management.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:46 +00:00 — Dev Container CLI startup

- **Scripts:** `Dockerfile`, `sql/01`–`08` via PostgreSQL's image entrypoint, and `.devcontainer/wait-for-database.sh` via `postStartCommand`.
- **Command:** `<session-state>/files/tools/devcontainers/node_modules/.bin/devcontainer up --workspace-folder <checkout> --id-label copilot.test=agregation-devcontainer-<id> --log-level info` (session, checkout and test resource identifiers redacted).
- **Environment:** test, isolated Dev Container and dedicated volume.
- **Result:** SUCCESS, exit 0. The CLI built and launched the image, initialized the schema and completed `postStartCommand`. PostgreSQL warned that trust authentication was enabled; its server listened only on the container's Unix socket.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:46 +00:00 — CSV import through Dev Container CLI

- **Script:** `scripts/python/import_csv.py`; input `data/csv/agreg_skyhost_eu_bibliographie.csv`.
- **Command:** `<session-state>/files/tools/devcontainers/node_modules/.bin/devcontainer exec --workspace-folder <checkout> --id-label copilot.test=agregation-devcontainer-<id> uv run --locked python scripts/python/import_csv.py data/csv/agreg_skyhost_eu_bibliographie.csv` (session, checkout and test resource identifiers redacted).
- **Environment:** test, isolated Dev Container and dedicated volume.
- **Result:** SUCCESS, exit 0. Imported 30 staged rows.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:47 +00:00 — Load books through Dev Container CLI

- **Script:** `sql/09_load_books_from_import.sql`.
- **Command:** `<session-state>/files/tools/devcontainers/node_modules/.bin/devcontainer exec --workspace-folder <checkout> --id-label copilot.test=agregation-devcontainer-<id> psql -v ON_ERROR_STOP=1 -f sql/09_load_books_from_import.sql` (session, checkout and test resource identifiers redacted).
- **Environment:** test, isolated Dev Container and dedicated volume.
- **Result:** SUCCESS, exit 0. Processed 30 staged rows and marked all 30 imported.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-15 14:47 +00:00 — SQL suite through Dev Container CLI

- **Script:** `scripts/powershell/test_schema.ps1`; uses `sql/01`–`10`.
- **Command:** `<session-state>/files/tools/devcontainers/node_modules/.bin/devcontainer exec --workspace-folder <checkout> --id-label copilot.test=agregation-devcontainer-<id> env PGPASSWORD=<placeholder> pwsh -NoLogo -NoProfile -File scripts/powershell/test_schema.ps1 -PgHost /var/run/postgresql -User postgres -SkipMigration` (session, checkout, test resource identifiers and unused password placeholder redacted).
- **Environment:** test, isolated Dev Container; migration test explicitly skipped.
- **Result:** SUCCESS, exit 0. Fresh-schema, graph, availability, loader and database-validation checks passed.
- **Git commit (HEAD):** `0afba25` (changes uncommitted).

---

## 2026-12-19 06:27 +01:00 (retroactive) — List the newly added CSV files (read-only, inline)

- **Purpose:** answer whether the new CSV files must be consolidated before import; list `data/csv` and print the first two lines of each file.
- **Script:** inline PowerShell (`Get-ChildItem`, `Get-Content -TotalCount 2`, `git status --short data`), **not saved** (violates AGENTS.md; read-only, no database access, nothing modified).
- **Environment:** development.
- **Result:** SUCCESS. 44 CSV files found in `data/csv/`; headers vary widely. Git commit not re-checked.

---

## 2026-12-19 06:32 +01:00 — Match the new CSV files to the imported batches (read-only)

- **Script:** `scripts/powershell/match_csv_to_batches.ps1` (new); **command:** `$env:PGPASSWORD='...'; .\scripts\powershell\match_csv_to_batches.ps1`
- **Environment:** production (read-only `SELECT` on `import_batch`/`import_row`) plus local file hashing.
- **Result:** SUCCESS, exit 0. The 4 imported files are byte-identical (same SHA-256) to files in `data/csv/`: `agreg_maths_books.csv` = `agreg-maths.fr__livres.csv`; `agreg_skyhost_eu_bibliographie.csv` = `agreg.skyhost.eu__bibliographie.csv`; `bibliographie_agregation_2026.csv` = `agreg.org__…__rapport_2026.csv`; `bibliography_agregation_online_2026.csv` = `agreg.org__…__rapport_2026-online.csv`. 40 of 44 files are not yet imported.
- **Git commit (HEAD):** `4ffe3d9068e41eaa24ad4d029a059813d1923db9` (changes uncommitted).

---

## 2026-12-19 06:34 +01:00 — Backup before the rename migration

- **Script:** `scripts/powershell/backup_database.ps1` (now portable: its defaults are `agregation_bibliography` and `pg_dump` from PATH). A first attempt with the defaults failed (`pg_dump` not on PATH; nothing ran after it, no database change). Rerun with explicit parameters.
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\backup_database.ps1 -Database agregation-bibliography -User postgres -PgDumpPath 'C:\Program Files\PostgreSQL\19\bin\pg_dump.exe'`
- **Environment:** production (read-only `pg_dump`).
- **Result:** FAILURE on the first attempt, then SUCCESS, exit 0: `backups/agregation-bibliography_20261219_063441.sql`, 497112 bytes. Note: `.gitignore` now ignores `backups/` (changed outside this task); this file is not tracked by git.

---

## 2026-12-19 06:35 +01:00 — Rename the 4 imported sources (real database)

- **Scripts:** `sql/migrations/004_rename_imported_sources.sql`, then `sql/10_validate_database.sql`; saved and reviewed before execution, run through `scripts/powershell/run_sql.ps1`.
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\run_sql.ps1 sql\migrations\004_rename_imported_sources.sql, sql\10_validate_database.sql -Database agregation-bibliography -User postgres -PsqlPath 'C:\Program Files\PostgreSQL\19\bin\psql.exe'`
- **Environment:** production (the real database); backup taken just before.
- **Result:** SUCCESS, exit 0. `UPDATE 4` (import_batch), `UPDATE 1` (location), `COMMIT`. Rows per batch unchanged (444, 36, 449, 30); the exam center is linked to `agreg.org__data__uploads__rapports__rapport_2026.csv`. Validation clean; summary `1086|0|0|1086|959|0`; Mathematics AVAILABLE 563, COUNT_UNKNOWN 13, MUST_BUY 510.
- **Git commit (HEAD):** `4ffe3d9068e41eaa24ad4d029a059813d1923db9` (changes uncommitted).

---

## 2026-12-19 06:41 +01:00 — Dry run of the batch CSV import (no database access)

- **Script:** `scripts/powershell/import_all_csv.ps1` (new); **command:** `$env:DATABASE_URL='postgresql://postgres@localhost:5432/agregation-bibliography'; .\scripts\powershell\import_all_csv.ps1 -DryRun` (no password in the URL; nothing is connected to in a dry run).
- **Environment:** development.
- **Result:** SUCCESS, exit 0. Lists the 44 files; 1 excluded (`…InformationsRentree2.csv`, exam subjects, not books). The 4 already-imported files are listed too; the importer's new duplicate guard skips them in a real run.
- **Git commit (HEAD):** `22e335c03df662ffc31bddda5d34341e7bd1a8e5` (changes uncommitted).

---

## 2026-12-19 06:42–06:43 +01:00 — `test_schema.ps1` with the extended mapping, the duplicate guard and migration 005 (three runs)

- **Script:** `scripts/powershell/test_schema.ps1` (updated: new-column mapping, `notes`, duplicate guard of `import_csv.py` through a real run against a scratch database, migration `005` on a copy of the real database). Files changed before these runs: `sql/06_create_import_book_candidate_view.sql`, `sql/09_load_books_from_import.sql`, `sql/migrations/005_extend_import_mapping.sql`, `scripts/python/import_csv.py`.
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\test_schema.ps1 -User postgres -SourceDatabase agregation-bibliography -PsqlPath '<pg>\psql.exe' -PgDumpPath '<pg>\pg_dump.exe'`
- **Environment:** test (scratch databases, dropped by the script; none left over). The real database was only read (state query and `pg_dump`).
- **Result:** run 1 FAILURE (my bug: wrong project root for `import_csv.py` in the test); run 2 FAILURE (my test CSV had a blank trailing row, which the importer correctly rejects); run 3 SUCCESS, "All checks passed". Migration test of 003 skipped (already up to date); migration 005 on the copy: view returns every row, 5 new columns, safe to re-run.
- **Git commit (HEAD):** `22e335c03df662ffc31bddda5d34341e7bd1a8e5` (changes uncommitted).

---

## 2026-12-19 06:44 +01:00 — Backup, then migration 005 (extended CSV mapping) on the real database

- **Scripts:** `scripts/powershell/backup_database.ps1`, then `sql/migrations/005_extend_import_mapping.sql` (which includes `sql/06_create_import_book_candidate_view.sql`), via `scripts/powershell/run_sql.ps1`; saved, reviewed and tested on a copy before execution.
- **Commands:** `$env:PGPASSWORD='...'; .\scripts\powershell\backup_database.ps1 -Database agregation-bibliography -User postgres -PgDumpPath '<pg>\pg_dump.exe'`; `.\scripts\powershell\run_sql.ps1 sql\migrations\005_extend_import_mapping.sql -Database agregation-bibliography -User postgres -PsqlPath '<pg>\psql.exe'`
- **Environment:** production (the real database).
- **Result:** SUCCESS, exit 0 for both. Backup `backups/agregation-bibliography_20261219_064420.sql` (497176 bytes, git-ignored). Migration: `DROP VIEW`, `CREATE VIEW`, `COMMIT` (only the view `import_book_candidate` changed; no data touched).
- **Git commit (HEAD):** `22e335c03df662ffc31bddda5d34341e7bd1a8e5` (changes uncommitted).

---

## 2026-12-19 06:46 +01:00 — Import of the new CSV files into staging (real database)

- **Script:** `scripts/powershell/import_all_csv.ps1` (runs `scripts/python/import_csv.py` per file).
- **Command:** `$env:PGPASSWORD='...'; $env:DATABASE_URL='postgresql://postgres@localhost:5432/agregation-bibliography'; .\scripts\powershell\import_all_csv.ps1`
- **Environment:** production (the real database); backup taken just before (06:44).
- **Result:** PARTIAL, exit 1. 33 files imported (one batch each, rows kept as JSONB); 4 already imported and skipped by the duplicate guard; 1 excluded (`…InformationsRentree2.csv`, exam subjects); 6 FAILED, each rejected before any write (the importer validates a file fully first), so nothing partial: `animathor.fr__…` (row 19: 10 columns instead of 7), `megamathsblog.blogspot.com__…` (row 32: 4 instead of 5), `perso.ens-rennes.fr__…` (row 27: 2 instead of 3), `sites.google.com__site__lauragaymath__…` (row 2: 8 instead of 7), `sites.google.com__view__newmegamaths__…` (row 2: 4 instead of 5), `www.agregorio.net__…` (row 14: 6 instead of 5). Cause: unquoted commas or missing fields in the source CSV. To be fixed, then re-imported.
- **Git commit (HEAD):** `22e335c03df662ffc31bddda5d34341e7bd1a8e5` (changes uncommitted).

---

## 2026-12-19 06:47–06:49 +01:00 — Find and repair the 6 malformed CSV files (no database access)

- **Scripts:** `scripts/python/check_csv_columns.py` (new, read-only: lists rows with the wrong number of columns) and `scripts/python/repair_csv.py` (new: writes repaired copies to `data/csv_repaired/` plus `repair_report.txt`; originals in `data/csv/` untouched). The user chose this approach when asked.
- **Commands:** `uv run python scripts/python/check_csv_columns.py <6 files>`; `uv run python scripts/python/repair_csv.py` (run twice: the first version put an `ISBN …` value in the edition column and made ` CAPES` a publisher; refined with a text-based ISBN/edition rule and one explicit, guarded override for `newmegamaths` row 116; its orphan next row `2022,` is deliberately left as is, the loader will flag it).
- **Environment:** development (local files only).
- **Result:** SUCCESS, exit 0. About 45 rows repaired (commas merged back into a title or subject, missing trailing fields padded, extra empty column resolved); every change is in `data/csv_repaired/repair_report.txt` (before/after). Temporary output `tmp\repair_out.txt` (gitignored) is not needed.
- **Git commit (HEAD):** `22e335c03df662ffc31bddda5d34341e7bd1a8e5` (changes uncommitted).

---

## 2026-12-19 06:50 +01:00 — Import of the 6 repaired CSV files into staging (real database)

- **Script:** `scripts/powershell/import_all_csv.ps1` with `-CsvDir data\csv_repaired` (runs `scripts/python/import_csv.py`).
- **Command:** `$env:PGPASSWORD='...'; $env:DATABASE_URL='postgresql://postgres@localhost:5432/agregation-bibliography'; .\scripts\powershell\import_all_csv.ps1 -CsvDir data\csv_repaired`
- **Environment:** production (the real database); backup of 06:44 precedes the first import.
- **Result:** SUCCESS, exit 0. 6 files imported (68, 51, 27, 124, 153, 20 rows); `import_batch.source_filename` is the original file name. With the 06:46 run, 39 new files are now staged, plus the 4 earlier ones.
- **Git commit (HEAD):** `22e335c03df662ffc31bddda5d34341e7bd1a8e5` (changes uncommitted).

---

## 2026-12-19 06:50 +01:00 — Backup, then load books from the staged rows (real database)

- **Scripts:** `scripts/powershell/backup_database.ps1`, then `sql/09_load_books_from_import.sql` and `sql/10_validate_database.sql` via `scripts/powershell/run_sql.ps1` (the loader was tested on synthetic rows and on a copy earlier; it was not rehearsed on a copy of this much larger staging data before this run, backup taken instead).
- **Commands:** `$env:PGPASSWORD='...'; .\scripts\powershell\backup_database.ps1 -Database agregation-bibliography -User postgres -PgDumpPath '<pg>\pg_dump.exe'`; `.\scripts\powershell\run_sql.ps1 sql\09_load_books_from_import.sql, sql\10_validate_database.sql -Database agregation-bibliography -User postgres -PsqlPath '<pg>\psql.exe'` (output saved to the gitignored `tmp\load_out.txt`).
- **Environment:** production (the real database).
- **Result:** SUCCESS, exit 0. Backup `backups/agregation-bibliography_20261219_065018.sql` (1109378 bytes, git-ignored). Loader processed 2123 pending rows: 3055 `IMPORTED`, 22 `REVIEWED`, 5 `REVIEW_REQUIRED`. Validation: every problem check empty; summary `3201 books | 0 dependencies | 3082 staged rows | 5 rows to handle`; Mathematics AVAILABLE 563, COUNT_UNKNOWN 13, MUST_BUY 2625 (inflated by duplicates not merged yet).
- **Git commit (HEAD):** `22e335c03df662ffc31bddda5d34341e7bd1a8e5` (changes uncommitted).

---

## 2026-12-19 06:50 +01:00 — Review the 5 flagged rows (read-only)

- **Script:** `sql/diagnostics/review_import_mismatches.sql` (updated to also show `source_url_raw`; by mistake first written as a second file `review_import_mismatches_tmp.sql`, which was never executed and was moved over the original, so no stray file remains), via `scripts/powershell/run_sql.ps1`.
- **Command:** `$env:PGPASSWORD='...'; .\scripts\powershell\run_sql.ps1 sql\diagnostics\review_import_mismatches.sql -Database agregation-bibliography -User postgres -PsqlPath '<pg>\psql.exe'`
- **Environment:** production (read-only `SELECT`).
- **Result:** SUCCESS, exit 0. 5 rows, all with no title in the source: `perso.ens-rennes…ref.csv` rows 21–23 (authors Carton; Cormen; Lassaigne et Rougemont), `lauragaymath…` row 2 (Al Fakir), `newmegamaths…` row 117 (the orphan "2022"). Left `REVIEW_REQUIRED`; nothing invented.
- **Git commit (HEAD):** `22e335c03df662ffc31bddda5d34341e7bd1a8e5` (changes uncommitted).
## 2026-12-19 18:56 UTC — Verify MégaMaths entry 83 (HEAD ed7822f)

- Test environment, in-memory PostgreSQL via @electric-sql/pglite. Initial npm setup failed with ENOENT on the default cache. Installation succeeded with npm install --cache /tmp/bib-cache --prefix /tmp/bib-test --ignore-scripts @electric-sql/pglite.
- Command and script: `NODE_PATH=/tmp/bib-test/node_modules node scripts/tests/newmegamaths_year.cjs` using sql/01_create_book.sql, sql/05_create_import_staging.sql and sql/data/04_fix_newmegamaths_year.sql.
- SUCCESS (exit 0). Expected conflict rejected. Year, provenance, status and rerun checks passed without warnings. No production changes.
- Archived PDFs inspected with pdftotext -layout. MégaMaths entry 83 confirms 2022 belongs to row 116. Rennes rows 21–23 give CAR14, CLRS10 and LDR93 only. Laura Gay row 2 gives Al Fakir without a title.
