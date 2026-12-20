# Awesome French Agrégation Bibliography

An awesome agrégation bibliography and study-roadmap project for mathematics and related subjects.

See more at [wiki.invariant.fun/](https://wiki.invariant.fun/doku.php?)

TL;DR : Some Generative Artificial Intelligence (gAI) is used to facilitate document processing while retaining human supervision over the graph's epistemic structure.

The repository combines:

- a visual bibliography graph;
- a text version of the mathematics topics and references;
- original CSV bibliographies;
- a PostgreSQL data model for cataloguing editions and study dependencies.

The project is in progress. Some files provide the roadmap, while the database schema and validation tools are still being completed and populated.

## Roadmap

The bibliography graph represents reference books as nodes and prerequisites as arrows.

![Mathematics roadmap](data/svg/mathematics-roadmap.drawio.svg)

In the graph, an arrow from A to B means that A is a prerequisite for B. In other words, you should study A before B. Colours distinguish topic types such as *Optional*, *Mandatory*, and the Agrégation.

When choosing between books for the same topic, compare the preface, introduction, table of contents, level of detail, and presentation order.

### Limitation

The current roadmap is truncated at a bibliography and dependency depth of 2: prerequisites are displayed up to two levels away from the reference book being considered. This is a practical stopping criterion for the initial version, not a claim that deeper references or prerequisites do not exist. The depth limit may be extended as the bibliography or dependency graph are developed.

## Original bibliography data

The `data/original` directory contains original data used as source bibliographies preserved for later import and manual review. They are then processed to a Comma-Separated value format.

### Methodology / Data collection and processing

TL;DR : Some Artificial Intelligence (AI) is used to facilitate document processing while retaining human control over the graph's epistemic structure.

The approach has three distinct stages, which are worth making explicit :

1. Corpus acquisition: collecting PDF and HTML documents containing bibliographic references.
  * The initial corpus consists of bibliographic documents associated with the French Agrégation, collected from PDF and HTML sources. These documents constitute the primary material from which the bibliographic graph is progressively constructed. See more at [wiki.invariant.fun/](https://wiki.invariant.fun/doku.php?id=mathematique)
2. Assisted linguistic processing (TAL/NLP): using ChatGPT and Microsoft Copilot to identify, extract, normalise and structure bibliographic information.
  * This stage facilitates the conversion of heterogeneous documentary sources into structured bibliographic data. AI-generated extractions are treated as working material and remain subject to human verification.
3. Human-validated graph construction: manually establishing, checking and encoding the dependencies between references.
  * The relationships between bibliographic entries are subsequently established and encoded manually. This includes identifying citation relationships, references to primary and secondary sources, intellectual dependencies and relevant contextual connections. The resulting graph is therefore not an automatically generated network of AI-inferred associations, but a manually constructed and validated relational structure informed by AI-assisted document processing.
4. Iterative graph expansion
  * Starting from the official Agrégation bibliography, the graph is progressively expanded through the identification of references contained in the initially collected documents and in subsequently discovered sources. This iterative process aims to construct a reflexive-transitive closure of the initial bibliographic corpus, subject to explicit relevance and verification criteria.

See more at [wiki.invariant.fun/](https://wiki.invariant.fun/doku.php?id=mathematique)

## PostgreSQL database

The database has one central table, `book`, where **each edition (and each volume of a set) is its own row**:

- `book`: title, volume, authors, publisher, edition label, year, ISBN (optional, not unique), subject;
- `dependency`: `book_id` depends on `prerequisite_id`, either `ESSENTIAL` or `RECOMMENDED`;
- `exam`, `location` and `book_availability`: one exam center per exam (Mathematics today; others can be added), other libraries, your own books, online access, and how many copies of each book exist where;
- `import_batch`, `import_row` and `book_source`: the raw CSV rows (as JSONB) and the books each row produced.

The dependency graph is directed and acyclic:

```text
dependent book -> prerequisite book
```

A PostgreSQL trigger rejects changes that would introduce a cycle. Keys are generated; ISBN is plain text and is never used as a key.

The design, the CSV mapping workflow and the analysis views are documented in [database design](docs/database_design.md).

### Codespaces and Docker

Open the repository in a GitHub Codespace or a Dev Container to build the included single-container development image. It includes PostgreSQL 16, Python 3.14, uv and PowerShell. On the first start it creates `agregation_bibliography` and runs SQL scripts `01`–`08`; CSV data is not imported automatically. The database is stored in a per-dev-container Docker volume, so it survives container rebuilds while that volume exists. A Codespaces full rebuild or deletion can remove the volume; keep separate backups.

The development container uses trust authentication and listens only on a Unix socket inside the container. It is for local development, not production; do not expose its database socket or change it to listen on a network without configuring authentication.

From the container terminal, import a CSV and load its books:

```bash
uv run --locked python scripts/python/import_csv.py data/csv/agreg.skyhost.eu__bibliographie.csv
psql -v ON_ERROR_STOP=1 -f sql/09_load_books_from_import.sql
psql -v ON_ERROR_STOP=1 -f sql/10_validate_database.sql
```

For standalone Docker use, build the same image and provide a PostgreSQL password at runtime:

```bash
docker build -t agregation-bibliography .
# Set POSTGRES_PASSWORD in your shell without committing it, then:
docker run -d --name agregation-bibliography -e POSTGRES_PASSWORD \
  -v agregation-bibliography-data:/var/lib/postgresql/data agregation-bibliography
docker exec -it agregation-bibliography psql
```

Both modes initialize the schema only when the data volume is empty. Existing volumes retain their data and must be upgraded with the migrations below when appropriate. For the PowerShell test suite inside the container, set `PGPASSWORD` to a nonempty placeholder for its prerequisite check and use `-PgHost /var/run/postgresql -User postgres`.

### SQL scripts

Run these in numbered order in a PostgreSQL database:

1. [Create books](sql/01_create_book.sql)
2. [Create dependencies](sql/02_create_dependency.sql)
3. [Prevent dependency cycles](sql/03_prevent_dependency_cycles.sql)
4. [Create locations and availability](sql/04_create_location_and_availability.sql)
5. [Create import staging tables](sql/05_create_import_staging.sql)
6. [Map CSV columns to a common shape (view)](sql/06_create_import_book_candidate_view.sql)
7. [Create graph analysis views](sql/07_create_analysis_views.sql)
8. [Create availability views](sql/08_create_availability_views.sql)
9. [Create books and copies from imported rows](sql/09_load_books_from_import.sql), **after** loading the CSV files
10. [Validate the database](sql/10_validate_database.sql), read-only

This sequence numbers only the current top-level schema and loading scripts. Upgrade scripts, data corrections, and diagnostics live in their own subdirectories and have independent numbering.

[sql/diagnostics/](sql/diagnostics) contains read-only queries to inspect the imported data, review rows that need attention, and find duplicates.

#### Miscellaneous SQL scripts

[sql/misc/](sql/misc) contains additional SQL scripts that were generated by ChatGP outside the main workflow in DBVeaver. They are not part of the main schema or loading sequence, but may be useful for reference or ad-hoc queries. The goals of these scripts are to provide examples of how to query the database, demonstrate specific features, or perform specific tasks that are not covered by the main scripts. They may include queries for data analysis, reporting, or troubleshooting. Mainly for reference, they are not guaranteed to be complete or consistent with the main schema and loading scripts.  

#### Running a single SQL script

```powershell
"C:\Program Files\PostgreSQL\19\bin\psql.exe" -U postgres -X -v ON_ERROR_STOP=1 -d agregation-bibliography -f "C:\Users\arm-x64\Documents\agregation-bibliography\sql\data\06_resolve_missing_titles.sql" 
```

The above command runs a single SQL script in a PostgreSQL database. Adjust the path to `psql.exe`, the username (-U) and the script file (-f) as needed.

### Example setup

From the repository root:

```bash
createdb agregation_bibliography

for n in 01 02 03 04 05 06 07 08; do
  psql -d agregation_bibliography -v ON_ERROR_STOP=1 -f sql/${n}_*.sql
done

# Load each CSV into staging (see scripts/python/import_csv.py), then:
psql -d agregation_bibliography -f sql/09_load_books_from_import.sql
psql -d agregation_bibliography -f sql/10_validate_database.sql
psql -d agregation_bibliography -f sql/diagnostics/review_import_mismatches.sql
```

Once dependencies are entered, see which foundations unlock the most books and whether you can use them on exam day:

```sql
SELECT book_id, title, volume, total_dependents, exam_day_copies, exam_day_status
FROM book_study_candidates
WHERE exam = 'Mathematics' AND total_prerequisites = 0 AND total_dependents > 0
LIMIT 10;
```

### Upgrading an existing database

A database created with the former `work`/`edition` schema can be upgraded in place with `001`. The staged CSV rows are kept; the old catalogue tables are dropped. `001` builds the current schema, so it replaces `002` and `003`. A database already on the book model only needs the later migrations in `sql/migrations/`, in numeric order: `002_add_location_address.sql` (address and phone on locations) and `003_add_exam.sql` (one exam center per exam).

```bash
psql -d agregation_bibliography -v ON_ERROR_STOP=1 -f sql/migrations/001_simplify_to_book_model.sql
psql -d agregation_bibliography -f sql/09_load_books_from_import.sql
```

### Backups

Database backups are stored locally in `backups/`, which is ignored by Git. Dumps contain database data and may be sensitive. Take a backup before any change to the real database:

```powershell
$env:PGPASSWORD = '<password>'
./scripts/powershell/backup_database.ps1      # writes backups/<database>_<timestamp>.sql
```

The PowerShell scripts work on Windows, macOS, and Linux with PowerShell 7+ and PostgreSQL client tools (`psql` and `pg_dump`) on `PATH`. They use the same `agregation_bibliography` database name as the setup commands above. The connection user defaults to libpq's normal behavior; set `PGUSER` or pass `-User` to choose another user.

To restore, create an empty database and run `psql -d <db> -f backups/<file>.sql`.

### Testing the SQL

[scripts/powershell/test_schema.ps1](scripts/powershell/test_schema.ps1) installs the schema on throw-away databases, checks the cycle trigger, the availability logic and the loader, and tests the migration on a copy of your database. Your real database is only read.

```powershell
$env:PGPASSWORD = '<password>'
./scripts/powershell/test_schema.ps1
```

## Editing the graphical roadmap

- [Editable Draw.io graph](data/drawio/mathematics-roadmap.drawio)
- [Rendered SVG graph](data/svg/mathematics-roadmap.drawio.svg)
- [Text bibliography](data/md/mathematics-roadmap-topics.md)

Open [the editable Draw.io file](data/drawio/mathematics-roadmap.drawio) in [diagrams.net](https://app.diagrams.net/), edit the graph, and export the SVG. Keep the SVG and editable source under `data/drawio/` and `data/svg/` and update this README if their locations change.

NB:
* These were present in the first iteration of the code as a support, and should be considered neither complete nor consitent.
* This will be removed at some point.

## Next steps

* CSV import,
* Develop graph analysis queries,
* An minimal viable program to select, view, modify nodes and edges into the database.

## Linked author catalog

The linked dump already includes migration 006. To upgrade the reviewed
2,509-book snapshot in dump/ instead, back it up and run
`psql -X -d your_database -f sql/migrations/006_authors.sql` from the repository root.
This one-time migration expects the reviewed credits from batches 00–02.
Use the earlier schema for historical cleanup scripts that write book.authors.

- Edit first_name, last_name and optional suffix or notes in **authors**.
  One edit affects every linked book. Check for homonyms before sharing an ID.
- Edit book metadata in **book_record**. Use **book_author** to connect book_id
  and author_id with positions starting at 1. Set additional_authors for incomplete lists.
- Browse **book** for the formatted credit. It is a view. New imports and ambiguous
  credits stay in unresolved_authors until reviewed. Clear that field when linking the
  reviewed people. Missing names stay null. Never add “et al.” as a person.
