# Database Design — Agrégation Bibliography

## 1. Purpose

Catalogue the books used for the French *agrégation*, record by hand which book depends on which, and analyse that graph to pick a few books to start studying.

The database is PostgreSQL. The source data comes from CSV files with different schemas.

## 2. Principles

- **One row per edition.** Two editions of the same title are two different books. There is no separate "work" entity.
- **Generated keys only.** ISBN is an optional text column. It is not a key and is not unique, because the sources are incomplete and noisy.
- **Dependencies are entered manually** and must form a directed acyclic graph (DAG).
- **Raw CSV rows are preserved** in staging. Mapping to `book` happens afterwards and is traceable.
- **Keep it flat.** Authors, publisher and subject are plain text columns. They can be split into their own tables later if analysis needs it.

## 3. Conceptual model (MCD)

```text
IMPORT_ROW  N ──── 0..1  BOOK  1 ──── 0..N  DEPENDENCY  N ──── 1  BOOK
(raw CSV row)            (edition)          (book → prerequisite)
```

| Relationship | Cardinality | Meaning |
|---|---|---|
| IMPORT_ROW — BOOK | N to 0..1 | Several source rows can describe one book (the same book listed in several CSVs). A row has no book until it is mapped. |
| BOOK — BOOK (via DEPENDENCY) | N to N | A book can have several prerequisites and be a prerequisite of several books. |

Direction: **`book_id` depends on `prerequisite_id`**. The prerequisite is studied first.

## 4. Logical model (MLD)

### BOOK

| Column | Type | Notes |
|---|---|---|
| book_id | BIGINT identity | PK, generated |
| title | TEXT | NOT NULL, not blank |
| subtitle | TEXT | |
| authors | TEXT | free text, e.g. `Daniel Perrin` |
| publisher | TEXT | free text |
| edition_label | TEXT | as written in the source, e.g. `2e édition` |
| volume | TEXT | |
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

### IMPORT_BATCH and IMPORT_ROW (staging)

`import_batch` has one row per imported file (name, checksum, date, status).
`import_row` has one row per CSV line:

| Column | Notes |
|---|---|
| import_row_id | PK, UUID |
| batch_id | FK → import_batch |
| source_row_number | position in the file |
| raw_data | JSONB with the original columns and values, untouched |
| book_id | nullable FK → book (`ON DELETE SET NULL`), set when the row is mapped |
| processing_status | `PENDING`, `REVIEW_REQUIRED`, `REVIEWED`, `IMPORTED`, `IGNORED`, `ERROR` |
| processing_notes | |

## 5. Importing CSV files with different schemas

1. **Load** each file into staging with `scripts/python/import_csv.py`. Any column layout works, because the row is stored as JSONB.
2. **Map** columns in the view `import_book_candidate` ([05_create_import_book_candidate_view.sql](../sql/05_create_import_book_candidate_view.sql)). Each target field is a `COALESCE` over the column names used by the different files. To support a new CSV, add its column names there.
3. **Create books** with [06_load_books_from_import.sql](../sql/06_load_books_from_import.sql). For each `PENDING` row it creates a book, cleans the ISBN (digits and `X` only) and extracts a 4-digit year. A row whose ISBN already belongs to a book is linked to that book instead. Rows without a title become `REVIEW_REQUIRED`. Books are never merged on title alone.
4. **Review duplicates** with `sql/diagnostics/find_duplicate_book_candidates.sql` and `review_duplicate_book_details.sql`.

Merging two books, keeping `K` and removing `D`, is done by hand:

```sql
UPDATE import_row SET book_id = K WHERE book_id = D;
UPDATE dependency SET book_id = K WHERE book_id = D;           -- may need care if K already has the pair
UPDATE dependency SET prerequisite_id = K WHERE prerequisite_id = D;
DELETE FROM book WHERE book_id = D;
```

The two dependency updates are checked by the cycle trigger. If the book already has an edge to the same target, delete the duplicate edge first.

## 6. Analysis views

Defined in [07_create_analysis_views.sql](../sql/07_create_analysis_views.sql). All are read-only and count both dependency kinds.

| View | Content |
|---|---|
| `book_closure` | every (book, prerequisite) pair, direct or indirect |
| `book_depth` | length of the longest prerequisite chain below each book (0 = foundation) |
| `book_graph_stats` | per book: depth, direct and total prerequisites, direct and total dependents |
| `book_starting_points` | books with no prerequisites, ordered by how many books they unlock (`total_dependents`) |
| `book_study_order` | a valid order in which every book follows all its prerequisites |

`book_depth` loops forever if a **cycle** ever gets into the data, for example if you disable the trigger. Leave the trigger on defined in  `03_prevent_dependency_cycles.sql`.

Typical queries:

```sql
-- Where to start: foundations that unlock the most books
SELECT book_id, title, total_dependents FROM book_starting_points LIMIT 10;

-- Everything needed before book 42
SELECT b.title
FROM book_closure c JOIN book b ON b.book_id = c.prerequisite_id
WHERE c.book_id = 42;
```

## 7. Business rules

| # | Rule |
|---|---|
| BR01 | Every book has a generated identifier. |
| BR02 | ISBN is optional, not unique and not a key. |
| BR03 | Each edition is its own book. |
| BR04 | A dependency links two distinct books, once per ordered pair. |
| BR05 | A dependency is `ESSENTIAL` or `RECOMMENDED`. |
| BR06 | The dependency graph is acyclic, whatever the kinds. |
| BR07 | Dependencies are created and maintained manually. |
| BR08 | Raw CSV rows are never modified or deleted by the mapping. |

## 8. Possible extensions

- A `work` table grouping editions, if you want to say "any edition of Rudin".
- Separate `author`, `publisher` and `subject` tables once the data is clean enough to normalise.
- A study-progress table (status, priority, dates), separate from the catalogue.
- A partial unique index on `isbn WHERE isbn IS NOT NULL`, once duplicates are resolved.
