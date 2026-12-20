# Database Design — Agrégation Bibliography

## 1. Purpose

Catalogue the books used for the French *agrégation*, record by hand which book depends on which, note where each book physically exists and in how many copies, and use both to pick a few books to start studying.

The database is PostgreSQL. The source data comes from four CSV files with different columns.

## 2. Principles

- **One row per edition, and per volume.** Two editions of the same title are two different books, and so are the volumes of a multi-volume set (they cover different topics and have their own copy counts). There is no separate "work" entity.
- **Generated keys only.** ISBN is an optional text column. It is not a key and is not unique, because the sources are incomplete and noisy.
- **Dependencies are entered manually** and must form a directed acyclic graph (DAG).
- **Availability is per book and per location.** What counts is what you can use on exam day.
- **Raw CSV rows are preserved** in staging. Mapping to `book` happens afterwards and is traceable.
- **Keep it flat.** Authors, publisher and subject are plain text columns. They can be split into their own tables later if analysis needs it.

## 3. Conceptual model (MCD)

```text
IMPORT_ROW ──N:N── BOOK ──0..N── DEPENDENCY ──0..N── BOOK
 (raw CSV row)   (via BOOK_SOURCE)   (book → prerequisite)
                    │
                  0..N
                    │
             BOOK_AVAILABILITY ──N..1── LOCATION ──0..1── EXAM
              (copies, url)         (exam center, library,   (Mathematics,
                                     mine, online)            Computer science…)
```

| Relationship | Cardinality | Meaning |
|---|---|---|
| IMPORT_ROW — BOOK (via BOOK_SOURCE) | N to N | One source row can give several books (the volumes of a set), and several rows can describe the same book. |
| BOOK — BOOK (via DEPENDENCY) | N to N | A book can have several prerequisites and be a prerequisite of several books. |
| BOOK — LOCATION (via BOOK_AVAILABILITY) | N to N | A book can exist at several locations, with a number of copies at each. |
| EXAM — LOCATION | 1 to 0..1 | An exam has exactly one exam-center location. Other locations (libraries, your books, online) belong to no exam. |

Direction of a dependency: **`book_id` depends on `prerequisite_id`**. The prerequisite is studied first.

## 4. Logical model (MLD)

### BOOK

| Column | Type | Notes |
|---|---|---|
| book_id | BIGINT identity | PK, generated |
| title | TEXT | NOT NULL, not blank. For a set, the title of the whole set. |
| subtitle | TEXT | |
| authors | TEXT | free text, e.g. `Daniel Perrin` |
| publisher | TEXT | free text |
| edition_label | TEXT | as written in the source, e.g. `2e édition` |
| volume | TEXT | e.g. `Tome 2- Suites et séries numériques` |
| publication_year | INTEGER | NULL or > 0 |
| language | TEXT | |
| isbn | TEXT | nullable, not unique, filled in later |
| subject | TEXT | |
| notes | TEXT | |

### DEPENDENCY

| Column | Type | Notes |
|---|---|---|
| book_id | BIGINT | PK part, FK → book, the dependent book |
| prerequisite_id | BIGINT | PK part, FK → book, the prerequisite |
| kind | TEXT | `ESSENTIAL` (default) or `RECOMMENDED` |
| note | TEXT | why, or which chapters |

Rules:

1. PK `(book_id, prerequisite_id)`: one dependency per ordered pair.
2. `book_id <> prerequisite_id`: no self-dependency.
3. Foreign keys are `ON DELETE RESTRICT`, so a book that is part of the graph cannot be deleted by accident.
4. **No cycles.** A trigger on INSERT and on UPDATE of either key follows the prerequisites of the new prerequisite and rejects the row if it reaches the dependent book. Both kinds count. A transaction-level advisory lock serialises graph changes, so concurrent sessions cannot each add half of a cycle.

### EXAM

| Column | Type | Notes |
|---|---|---|
| exam_id | BIGINT identity | PK |
| name | TEXT | unique, e.g. `Mathematics`, `Physics-Chemistry`, `Computer science` |
| notes | TEXT | |

### LOCATION

| Column | Type | Notes |
|---|---|---|
| location_id | BIGINT identity | PK |
| name | TEXT | unique |
| kind | TEXT | `EXAM_CENTER`, `LIBRARY`, `PERSONAL` or `ONLINE` |
| exam_id | BIGINT | FK → exam. Required for `EXAM_CENTER`, NULL for every other kind. |
| source_filename | TEXT | unique, nullable. The CSV file listing this location's holdings. |
| address | TEXT | postal address, several lines allowed |
| phone | TEXT | |
| notes | TEXT | |

- `EXAM_CENTER`: the library available during the oral of **one** exam. A unique index allows only one center per exam, and a check constraint ties `exam_id` to this kind. If two exams are held on the same site, create two `EXAM_CENTER` locations (each has its own holdings list and CSV).
- `LIBRARY`: any other library (public, university…).
- `PERSONAL`: books you own or plan to buy, which you can bring.
- `ONLINE`: online access.

[04_create_location_and_availability.sql](../sql/04_create_location_and_availability.sql) creates the exam `Mathematics` and three starting locations: `Exam center library` (attached to Mathematics, linked to `agreg.org__data__uploads__rapports__rapport_2026.csv`), `My books` and `Online`. Rename them or add libraries as you wish.

To add another exam:

```sql
INSERT INTO exam (name) VALUES ('Computer science');

INSERT INTO location (name, kind, exam_id, address, phone, source_filename)
VALUES ('Computer science center library', 'EXAM_CENTER',
        (SELECT exam_id FROM exam WHERE name = 'Computer science'),
        '…', '…', 'computer_science_holdings.csv');
```

### BOOK_AVAILABILITY

| Column | Type | Notes |
|---|---|---|
| book_id | BIGINT | PK part, FK → book |
| location_id | BIGINT | PK part, FK → location |
| copies | INTEGER | NULL or >= 0 |
| url | TEXT | online copy or catalogue entry |
| note | TEXT | |
| checked_on | DATE | when you verified it |

Meaning of `copies`:

| Value | Meaning |
|---|---|
| `0` | checked, the location has no copy |
| `n > 0` | `n` copies |
| `NULL` | listed but count unknown, or not applicable (online) |
| (no row) | not checked |

### IMPORT_BATCH, IMPORT_ROW and BOOK_SOURCE (staging)

`import_batch` has one row per imported file (name, checksum, date, status).
`import_row` has one row per CSV line: the raw columns as JSONB (untouched), its position in the file, a `processing_status` (`PENDING`, `REVIEW_REQUIRED`, `REVIEWED`, `IMPORTED`, `IGNORED`, `ERROR`) and `processing_notes`.
`book_source (book_id, import_row_id)` records which books each row produced. A row with no entry has not been turned into books.

## 5. Importing CSV files with different schemas

1. **Load** each file into staging with `scripts/python/import_csv.py`. Any column layout works, because the row is stored as JSONB.
2. **Map** columns in the view `import_book_candidate` ([06_create_import_book_candidate_view.sql](../sql/06_create_import_book_candidate_view.sql)). Each target field is a `COALESCE` over the column names used by the different files. To support a new CSV, add its column names there.
3. **Create books** with [09_load_books_from_import.sql](../sql/09_load_books_from_import.sql). For each `PENDING` row it:
   - cleans the ISBN (digits and `X` only) and matches it against existing ISBNs after the same normalization;
   - accepts a publication year only when the field contains a four-digit year or a four-digit year range; other values remain in the raw staged row and produce a NULL `publication_year`;
   - links a single-volume row to an existing book when its ISBN already belongs to one, otherwise creates a new book. Books are never merged on title alone;
   - for a file linked to a location (a holdings list), splits a title such as `Series — Tome 1 — Tome 2` into one book per volume and records each volume's own copy count at that location. If the number of volumes and counts differ, the title is missing, or one ISBN is supplied for multiple volumes, the row becomes `REVIEW_REQUIRED` and nothing is guessed. A row without any count gives `copies = NULL`.
4. **Review** rows that need attention with [review_import_mismatches.sql](../sql/diagnostics/review_import_mismatches.sql), and possible duplicates with [find_duplicate_book_candidates.sql](../sql/diagnostics/find_duplicate_book_candidates.sql) and [review_duplicate_book_details.sql](../sql/diagnostics/review_duplicate_book_details.sql).

To add another library's holdings list, insert a `location` whose `source_filename` is that file, load the file, then run the loader again.

### Fixing a row by hand

`review_import_mismatches.sql` shows each flagged row with its OCR transcription. Create the books, link them to the row, add their copies, and mark the row as reviewed:

```sql
INSERT INTO book (title, authors, publisher) VALUES ('Calcul différentiel', 'AVEZ A.', 'Masson')
RETURNING book_id;                                   -- say 1100

INSERT INTO book_source (book_id, import_row_id) VALUES (1100, '<import_row_id>');

INSERT INTO book_availability (book_id, location_id, copies)
VALUES (1100, (SELECT location_id FROM location WHERE name = 'Exam center library'), 2);

UPDATE import_row SET processing_status = 'REVIEWED' WHERE import_row_id = '<import_row_id>';
```

Repeat for each book hidden in the row. Some rows contain two or three unrelated books merged by the original text extraction.

The 22 rows flagged on the first load were fixed this way by [02_fix_flagged_import_rows.sql](../sql/data/02_fix_flagged_import_rows.sql), a reviewable list of every book with its copies (59 books). Authors and publishers that the OCR text did not give were first left empty and the books noted `Check the PDF`; [03_complete_book_details_from_pdf.sql](../sql/data/03_complete_book_details_from_pdf.sql) then filled in the 14 of them from the original list (jury report 2026, `data/original/pdf/`), with the PDF page in each book's note. To look something up in a PDF:

```powershell
uv run --with pypdf python scripts/python/search_pdf.py data\original\pdf\<file>.pdf "title or author" --context 3
```

### Merging two duplicate books

Keep `K`, remove `D`:

```sql
UPDATE book_source SET book_id = K WHERE book_id = D;
UPDATE book_availability SET book_id = K WHERE book_id = D;   -- delete conflicting rows first
UPDATE dependency SET book_id = K WHERE book_id = D;           -- delete conflicting rows first
UPDATE dependency SET prerequisite_id = K WHERE prerequisite_id = D;
DELETE FROM book WHERE book_id = D;
```

A "conflicting" row is one where `K` already has the same pair (`book_source`, `dependency`) or the same location (`book_availability`). The dependency updates are checked by the cycle trigger.

## 6. Analysis views

All are read-only. The graph views count both dependency kinds.

| View | Content |
|---|---|
| `book_closure` | every (book, prerequisite) pair, direct or indirect |
| `book_depth` | length of the longest prerequisite chain below each book (0 = foundation) |
| `book_graph_stats` | per book: depth, direct and total prerequisites, direct and total dependents |
| `book_starting_points` | books with no prerequisites, ordered by how many books they unlock |
| `book_study_order` | a valid order in which every book follows all its prerequisites |
| `book_access` | **per book and per exam**: copies at that exam's center, copies you own, `exam_day_copies`, copies and number of other libraries, online access, `exam_day_status` |
| `book_study_candidates` | graph position and availability side by side, per exam |

`exam_day_copies` is the number of copies at the center **of that exam** plus the copies you own. Other exams' centers are ignored. `exam_day_status` is:

| Status | Meaning |
|---|---|
| `AVAILABLE` | at least one copy on exam day |
| `COUNT_UNKNOWN` | listed at the exam center, count unknown |
| `MUST_BUY` | no copy on exam day |

Other libraries and online access never make a book `AVAILABLE`. This matches the logic "a book at libraries X, Y and Z but not at the exam center has to be bought", while a book with one copy at the exam center ranks above it, and one with three copies ranks above that.

A book that is absent from the exam-center list counts as 0 copies there, so load the complete list before relying on `MUST_BUY`.

Every query on these views needs an `exam` filter, since there is one row per book and exam.

Typical queries:

```sql
-- Foundations that unlock the most books, with their exam-day situation
SELECT book_id, title, volume, total_dependents, exam_day_copies, exam_day_status
FROM book_study_candidates
WHERE exam = 'Mathematics' AND total_prerequisites = 0 AND total_dependents > 0
LIMIT 20;

-- Books worth buying: they unlock a lot but are not available on exam day
SELECT book_id, title, volume, total_dependents, other_library_copies, available_online
FROM book_study_candidates
WHERE exam = 'Mathematics' AND exam_day_status = 'MUST_BUY' AND total_dependents > 0;

-- Everything needed before book 42
SELECT b.title, b.volume
FROM book_closure c JOIN book b ON b.book_id = c.prerequisite_id
WHERE c.book_id = 42;
```

### Why online access is tracked separately

Online copies are unlimited, so they cannot be compared with a number of copies. They matter at a different moment:

- **Preparation:** an online copy lets you study the book without buying it. It is tracked as an `ONLINE` location with a `url`, and shown as `available_online`.
- **Exam day:** unless the rules of the oral allow electronic access (check them), an online copy does not help. It is never added to `exam_day_copies`.

## 7. Business rules

| # | Rule |
|---|---|
| BR01 | Every book has a generated identifier. |
| BR02 | ISBN is optional, not unique and not a key. |
| BR03 | Each edition, and each volume of a set, is its own book. |
| BR04 | A dependency links two distinct books, once per ordered pair. |
| BR05 | A dependency is `ESSENTIAL` or `RECOMMENDED`. |
| BR06 | The dependency graph is acyclic, whatever the kinds. |
| BR07 | Dependencies are created and maintained manually. |
| BR08 | Raw CSV rows are never modified or deleted by the mapping. |
| BR09 | A book has at most one availability row per location. |
| BR10 | Copies are never negative; online access is never counted as copies. |
| BR11 | Each exam has exactly one exam-center location; other locations have no exam. |
| BR12 | Exam-day copies of a book for an exam are the copies at that exam's center plus the copies you own. |

## 8. Possible extensions

- A `work` table grouping editions, if you want to say "any edition of Rudin".
- Separate `author`, `publisher` and `subject` tables once the data is clean enough to normalise.
- A study-progress table (status, priority, dates), separate from the catalogue.
- A partial unique index on `isbn WHERE isbn IS NOT NULL`, once duplicates are resolved.
- A loan table (who has a copy, until when), if you start borrowing from libraries.
