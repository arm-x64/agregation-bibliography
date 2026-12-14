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

The database design separates an intellectual work from a particular edition:

- `work`: a title-independent intellectual work;
- `edition`: a publication with metadata such as year, ISBN, publisher, and language;
- `author` and `publisher`: bibliographic entities;
- `physical_copy`: an owned or managed copy of an edition;
- `subject`: a hierarchical topic, such as mathematics or one of its subfields;
- `edition_author` and `edition_subject`: many-to-many associations;
- `dependency`: a prerequisite relationship between editions.

The dependency graph is directed and acyclic:

```text
dependent edition -> prerequisite edition
```

Dependencies may be `ESSENTIAL` or `RECOMMENDED`. A PostgreSQL trigger rejects changes that would introduce a cycle. ISBN values are stored as text and are not used as unique identifiers.

The design and planned import workflow are documented in [database design](docs/database_design.md).

### SQL scripts

Run the scripts in numbered order in a PostgreSQL database:

1. [Create works and editions](sql/01_create_work_and_edition.sql)
2. [Create authors and publishers](sql/02_create_author_and_publisher.sql)
3. [Create the subject hierarchy](sql/03_create_subject.sql)
4. [Create physical copies](sql/04_create_physical_copy.sql)
5. [Create edition dependencies](sql/05_create_dependencies.sql)
6. [Prevent dependency cycles](sql/06_prevent_dependency_cycles.sql)
7. [Validate database integrity](sql/07_validate_database.sql)

The validation script is read-only and reports missing foreign-key validation, orphaned or incomplete records, possible duplicates, dependency cycles, subject hierarchy problems, and physical-copy issues. It also returns a database summary.

### Example setup

Create a database and execute the scripts from the repository root:

```bash
createdb agregation_bibliography

for file in sql/*.sql; do
  case "$file" in
    sql/07_validate_database.sql) ;;
    *) psql -d agregation_bibliography -f "$file" ;;
  esac
done

psql -d agregation_bibliography -f sql/07_validate_database.sql
```

PostgreSQL must provide UUID generation for `gen_random_uuid()`. For older PostgreSQL installations, enable `pgcrypto` before running the schema scripts:

```sql
CREATE EXTENSION IF NOT EXISTS pgcrypto;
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