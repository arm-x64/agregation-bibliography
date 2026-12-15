# Awesome French Agrégation Bibliography

An awesome agrégation bibliography and study-roadmap project for mathematics and related subjects.

See more at [wiki.invariant.fun/](https://wiki.invariant.fun/doku.php?)

The repository combines:

- a visual bibliography graph;
- a text version of the mathematics topics and references;
- original CSV bibliographies;
- a PostgreSQL data model for cataloguing editions and study dependencies.

The project is in progress. Some files provide the roadmap, while the database schema and validation tools are still being completed and populated.

## Roadmap

The bibliography graph represents reference books as nodes and prerequisites as arrows.

![Mathematics roadmap](data/original/svg/mathematics-roadmap.drawio.svg)

In the graph, an arrow from A to B means that A is a prerequisite for B. In other words, you should study A before B. Colours distinguish topic types such as *Optional*, *Mandatory*, and the Agrégation.

When choosing between books for the same topic, compare the preface, introduction, table of contents, level of detail, and presentation order.

## Original bibliography data

The `data/original/csv/` directory contains source bibliographies preserved for later import and manual review:

| File | Format | Approximate size |
|---|---|---:|
| `agreg_maths_books.csv` | Comma-separated | 444 data rows |
| `agreg_skyhost_eu_bibliographie.csv` | Comma-separated | 30 data rows |
| `bibliographie_agregation_2026.csv` | Semicolon-separated | 449 data rows |
| `bibliography_agregation_online_2026.csv` | Semicolon-separated | 36 data rows |

These are original source files, not a normalised database import. Titles, authors, publishers, editions, and ISBNs may contain OCR errors or duplicate records. Importing them must therefore include a staging step and manual deduplication rather than merging records automatically.

See more at [wiki.invariant.fun/](https://wiki.invariant.fun/doku.php?id=mathematique)

## PostgreSQL database

The database has one central table, `book`, where **each edition is its own row**:

- `book`: title, authors, publisher, edition label, year, ISBN (optional, not unique), subject;
- `dependency`: `book_id` depends on `prerequisite_id`, either `ESSENTIAL` or `RECOMMENDED`;
- `import_batch` and `import_row`: the raw CSV rows (as JSONB), each optionally linked to the book it was mapped to.

The dependency graph is directed and acyclic:

```text
dependent book -> prerequisite book
```

A PostgreSQL trigger rejects changes that would introduce a cycle. Keys are generated; ISBN is plain text and is never used as a key.

The design, the CSV mapping workflow and the analysis views are documented in [database design](docs/database_design.md).

### SQL scripts

Run these in numbered order in a PostgreSQL database:

1. [Create books](sql/01_create_book.sql)
2. [Create dependencies](sql/02_create_dependency.sql)
3. [Prevent dependency cycles](sql/03_prevent_dependency_cycles.sql)
4. [Create import staging tables](sql/04_create_import_staging.sql)
5. [Map CSV columns to a common shape (view)](sql/05_create_import_book_candidate_view.sql)
6. [Create books from imported rows](sql/06_load_books_from_import.sql), **after** loading the CSV files
7. [Create analysis views](sql/07_create_analysis_views.sql), run before step 6 or after, it does not matter
8. [Validate the database](sql/08_validate_database.sql), read-only

[sql/diagnostics/](sql/diagnostics) contains read-only queries to inspect the imported data and find duplicates.

### Example setup

From the repository root:

```bash
createdb agregation_bibliography

for n in 01 02 03 04 05 07; do
  psql -d agregation_bibliography -v ON_ERROR_STOP=1 -f sql/${n}_*.sql
done

# Load each CSV into staging (see scripts/python/import_csv.py), then:
psql -d agregation_bibliography -f sql/06_load_books_from_import.sql
psql -d agregation_bibliography -f sql/08_validate_database.sql
```

Once dependencies are entered, see which foundations unlock the most books:

```sql
SELECT book_id, title, total_dependents FROM book_starting_points LIMIT 10;
```

### Upgrading an existing database

A database created with the former `work`/`edition` schema can be upgraded in place. The staged CSV rows are kept; the old catalogue tables are dropped.

```bash
psql -d agregation_bibliography -v ON_ERROR_STOP=1 -f sql/migrations/001_simplify_to_book_model.sql
psql -d agregation_bibliography -f sql/06_load_books_from_import.sql
```

## Editing the graphical roadmap

- [Editable Draw.io graph](data/original/drawio/mathematics-roadmap.drawio)
- [Rendered SVG graph](data/original/svg/mathematics-roadmap.drawio.svg)
- [Text bibliography](data/original/md/mathematics-roadmap-topics.md)

Open [the editable Draw.io file](data/original/drawio/mathematics-roadmap.drawio) in [diagrams.net](https://app.diagrams.net/), edit the graph, and export the SVG. Keep the SVG and editable source under `data/original/` and update this README if their locations change.

NB:
* These were present in the first iteration of the code as a support, and should be considered neither complete nor consitent.
* This will be removed at some point.

## Next steps

* CSV import,
* Develop graph analysis queries,
* An minimal viable program to select, view, modify nodes and edges into the database.