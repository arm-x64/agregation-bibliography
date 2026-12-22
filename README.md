# French Agrégation Mathematics Bibliography

Find books for the French agrégation de mathématiques, trace each reference back to its source, and plan what to study first.

[Browse topics and books](data/md/mathematics-roadmap-topics.md) · [Open the roadmap](data/svg/mathematics-roadmap.drawio.svg) · [Read the review results](data/review/deduplication-status-2026-12-20.md) · [Project wiki](https://wiki.invariant.fun/doku.php?id=mathematique)

## Which catalogue do I get?

| Stage | Book records | What it contains |
| --- | ---: | --- |
| [Historical snapshot](dump/agregation-authors-1797767456.dump) | 2,509 | Reviewed author credits stored as text in the `book` table |
| [Editorial checkpoint](scripts/bash/replay_editorial_review_offline.sh) | 2,496 | Linked authors and source corrections through step 18 |
| [Reviewed catalogue](dump/agregation-reviewed-2310.dump) | 2,310 | Decisions through step 213, including edition and format reviews |

**[Download the reviewed PostgreSQL 17 dump](dump/agregation-reviewed-2310.dump)** and its [SHA-256 checksum](dump/agregation-reviewed-2310.dump.sha256). The reviewed dump includes 1,089 authors and 3,327 author credits. You can use it directly without replaying migrations.

The PostgreSQL 17 test catalogue retains 3,082 original import rows, 3,211 citation links and 564 inventory rows covering 1,236 recorded copies. One source row can cite several books. Multiple citations of one book do not imply extra copies.

The final audit flagged nine pairs. Reviewers kept seven print and digital pairs separate and retained two other pairs after individual review. No flagged pair awaits a decision. Different titles or author credits can still hide duplicates. Some edition, printing and ISBN details also remain unverified; these metadata questions do not reopen the nine merge decisions. See the [final status report](data/review/deduplication-status-2026-12-20.md), the [detailed decision register](data/review/holds-after-dantzer.md) and the [edition and evidence notes](data/review/duplicate_edition_holds.md).

## Restore the reviewed catalogue

Use a local PostgreSQL 17 test server with `sha256sum`, `createdb`, `pg_restore` and `psql` on your path. Run the commands from the repository root with a role that can create databases. Check your connection settings first. Choose an unused database name and use it consistently.

```bash
(cd dump && sha256sum -c agregation-reviewed-2310.dump.sha256) &&
createdb -T template0 agregation_reviewed &&
pg_restore --single-transaction --no-owner --no-acl \
  -d agregation_reviewed dump/agregation-reviewed-2310.dump &&
psql -X -v ON_ERROR_STOP=1 -d agregation_reviewed -c 'SELECT count(*) FROM book;'
```

Expect **2310**. To browse visually, connect DBeaver or pgAdmin to the same server and open `agregation_reviewed → public → Views → book`.

### Reproduce the review from the historical snapshot (optional)

Use a separate, disposable PostgreSQL 17 cluster for replay. The scripts check specific starting states. Running every SQL file alphabetically would mix previews, writes and checks.

1. [Replay the author and source review](scripts/bash/replay_editorial_review_offline.sh) from the historical 2,509-record snapshot through step 18. This Bash script takes the PostgreSQL 17 binary directory and a new scratch directory. It uses Python 3 and single-user PostgreSQL. Run it as a non-root user on Linux with the `C.utf8` locale available.
2. The [deduplication checkpoint script](scripts/bash/rebuild_dedup_checkpoint.sh) requires a separately verified **2,496-record** archive and stops at step 113. The [Fuhrmann checkpoint script](scripts/bash/rebuild_fuhrmann_checkpoint.sh) is an alternative starting from that same archive and stops at step 172. Neither accepts the historical 2,509-record snapshot as its starting state. The 2,496-record checkpoint is a distinct intermediate artefact; do not substitute the final 2,310-record dump.
3. For the remaining steps, follow the [execution log](logs/execution_log.md) in numerical order from the chosen checkpoint. The [review runner](scripts/bash/review_print_cases.sh) uses the isolated database `zuily_merge_test` on port 55439. Its `verify` mode **applies and commits changes** after a rollback preview. Use it only on a trusted local test machine.
4. Run the [database validation checks](sql/10_validate_database.sql) and the [duplicate audit](scripts/bash/audit_tauvel_checkpoint.sh) against the test cluster. Compare the counts with the [final report](data/review/deduplication-status-2026-12-20.md).

The execution log is an historical audit trail, not a single copy-paste replay script. Some early entries are explicitly retroactive, and not every historical command has a complete timestamp or execution environment recorded. Do not infer missing details. For the recommended reproducible starting point, restore the reviewed dump above. Read the [execution-log guide](logs/README.md) for the provenance and limitations of the historical log.

## Browse and edit linked authors

After [migration 006](sql/migrations/006_authors.sql), `book` is a view that displays credits as `Firstname LASTNAME`, with coauthors separated by semicolons. The migration expects the reviewed snapshot and runs as part of the author replay.

| To change | Edit | How |
| --- | --- | --- |
| Title, volume, publisher, year, edition or ISBN | `book_record` | Select the correct edition by `book_id`. ISBN is optional and may repeat. |
| A person's name | `authors` | Check for homonyms first. A correction affects every linked book. |
| Author order | `book_author` | Link `book_id` and `author_id` with positions starting at 1. |
| Incomplete credits | `book_record` | Keep ambiguous text in `unresolved_authors` until reviewed. Use `additional_authors` for an incomplete list. |
| Copies at a location | `book_availability` | Check the location and source before changing a count. |

Keep missing names null. Never create an author named “et al.” Preserve the original import rows and use `book_source` to trace citations.

## Study roadmap

![Mathematics study roadmap](data/svg/mathematics-roadmap.drawio.svg)

In the diagram, **A → B means study A before B**. It shows up to two levels of prerequisites. The SQL table records the same relationship as `book_id = B` and `prerequisite_id = A`. The reviewed catalogue currently has zero dependency rows, so use the diagram for study planning.

Edit the [Draw.io source](data/drawio/mathematics-roadmap.drawio) in [diagrams.net](https://app.diagrams.net/), export the [SVG](data/svg/mathematics-roadmap.drawio.svg), and update the [topic list](data/md/mathematics-roadmap-topics.md) alongside it.

## Sources and development

The [original documents](data/original) include PDF and HTML bibliographies. ChatGPT and Microsoft Copilot assisted with extraction and normalisation. People review the [CSV data](data/csv), [repaired files](data/csv_repaired), edition decisions and prerequisite relationships.

For an independent import experiment, start with an empty database. Run the [top-level SQL scripts](sql) 01–08 in order, stage CSV files with the [importer](scripts/python/import_csv.py), then run the [loader](sql/09_load_books_from_import.sql) and [validation checks](sql/10_validate_database.sql). This builds the initial schema. It does not reproduce the editorial review.

- [Database design and import mapping](docs/database_design.md)
- [Schema migrations](sql/migrations) and [data corrections](sql/data)
- [Backup helper](scripts/powershell/backup_database.ps1), [schema tests](scripts/powershell/test_schema.ps1) and [README link checker](scripts/powershell/check_readme_links.ps1)
- [Contribution and logging instructions](AGENTS.md)
