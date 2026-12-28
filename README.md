# French Agrégation Mathematics Bibliography

Find books for the French agrégation de mathématiques, trace each reference back to its source, and plan what to study first.

[Browse topics and books](data/md/mathematics-roadmap-topics.md) · [Open the roadmap](data/svg/mathematics-roadmap.drawio.svg) · [Read the review results](data/review/deduplication-status-2026-12-20.md) · [Project wiki](https://wiki.invariant.fun/doku.php?id=mathematique)

## Which catalogue do I get?

| Stage | Book records | What it contains |
| --- | ---: | --- |
| [Historical snapshot](dump/agregation-authors-1797767456.dump) | 2,509 | Reviewed author credits stored as text in the `book` table |
| [Editorial checkpoint](scripts/bash/replay_editorial_review_offline.sh) | 2,496 | Linked authors and source corrections through step 18 |
| [Reviewed catalogue](dump/agregation-reviewed-2310.dump) · [SHA-256](dump/agregation-reviewed-2310.dump.sha256) | 2,310 | Step 213, with 1,089 author records and 3,327 credits. Keep this archive for replay. |
| [Enriched catalogue](dump/agregation-enriched-2310-320.dump) · [SHA-256](dump/agregation-enriched-2310-320.dump.sha256) | 2,310 | [Step 320](logs/metadata/320_execution.md), with 1,203 author records and 3,865 credits |

**[Download the enriched PostgreSQL 17 dump](dump/agregation-enriched-2310-320.dump)** and its [SHA-256 checksum](dump/agregation-enriched-2310-320.dump.sha256). It includes migrations 214–320. Restore it directly and skip those migrations.

The PostgreSQL 17 test catalogue retains 3,082 original import rows, 3,211 citation links and 564 inventory rows covering 1,236 recorded copies. One source row can cite several books. Multiple citations of one book do not imply extra copies.

The final audit flagged nine pairs. Reviewers kept seven print and digital pairs separate and retained two other pairs after individual review. No flagged pair awaits a decision. Different titles or author credits can still hide duplicates. Some edition, printing and ISBN details also remain unverified; these metadata questions do not reopen the nine merge decisions. See the [final status report](data/review/deduplication-status-2026-12-20.md), the [detailed decision register](data/review/holds-after-dantzer.md) and the [edition and evidence notes](data/review/duplicate_edition_holds.md).

## Restore the enriched catalogue

Use a local PostgreSQL 17 test server with Bash, `cmp`, `sha256sum`, `createdb`, `pg_restore` and `psql` on your path. Run the commands from the repository root with a role that can create databases. Check your connection settings first. Choose an unused database name and use it consistently.

```bash
set -o pipefail
(cd dump && sha256sum -c agregation-enriched-2310-320.dump.sha256) &&
createdb -T template0 agregation_enriched_320 &&
pg_restore --single-transaction --no-owner --no-acl \
  -d agregation_enriched_320 dump/agregation-enriched-2310-320.dump &&
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 \
  -f sql/diagnostics/verify_320_catalogue.sql \
  -f sql/10_validate_database.sql \
  -f sql/diagnostics/audit_metadata_final_checkpoint.sql &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_320 \
  -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
  cmp dump/agregation-enriched-2310-320.fingerprints.txt -
```

Expect **2,310** records, 3,082 imported rows, 3,211 citations, 564 inventory rows, 1,236 copies, 1,203 authors and 3,865 credits. The [step 320 check](sql/diagnostics/verify_320_catalogue.sql) also checks the six updated records. Browse `agregation_enriched_320 → public → Views → book` in DBeaver or pgAdmin.

### Rebuild the enriched archive from step 213

Run the [export script](scripts/bash/export_metadata_checkpoint_320.sh) from the repository root as a non-root user on Linux with Bash, GNU coreutils, Git, the `C.utf8` locale, PostgreSQL 17 server and client tools, and port 55439 free on loopback. Supply the PostgreSQL binary directory and a **new** output directory. The script starts and stops its own cluster, retains private working files under the printed path in `/tmp` and appends to the [execution log](logs/execution_log.md).

```bash
bash scripts/bash/export_metadata_checkpoint_320.sh /usr/lib/postgresql/17/bin ../export320
```

The original `.sql` paths remain the entry points. Run them with `psql -X -v ON_ERROR_STOP=1 -f` or the [standalone runner](scripts/review/run_standalone_author_review.py) so that relative `\ir` includes resolve. Each preview and commit shares a [batch body](sql/data/metadata) and ends with an explicit `ROLLBACK` or `COMMIT`. Keep the [shared guards and updates](sql/data/metadata/shared) with the batch files. To check the expanded SQL against the published step 320 revision, run `python3 scripts/review/metadata_sql.py 8ea2636` in a checkout with that commit available.

1. Verify the step 213 checksum, restore into an empty database and check the [starting state](sql/diagnostics/verify_213_lelong.sql). Apply steps 214–262 as in the [262 rebuild](scripts/bash/rebuild_metadata_checkpoint_262.sh).
2. For each step from 263 through 320, run its rollback preview and then its migration. PostgreSQL sequences advance even on rollback. Skipping previews changes author IDs and breaks the [step 287 roster check](sql/data/287_metadata_linked_documents.sql).
3. Check step 320 and run the [global validation](sql/10_validate_database.sql), [source and stock audit](sql/diagnostics/audit_metadata_final_checkpoint.sql) and [metadata audit](sql/diagnostics/audit_reviewed_metadata.sql). Compare import, citation and inventory fingerprints with 213. Author records and credits legitimately change during enrichment.
4. Compare the rebuilt catalogue against the [23 reference fingerprints](dump/agregation-enriched-2310-320.fingerprints.txt). Export with `pg_dump -Fc`, restore into a second empty database and repeat the checks. Compare [all public tables, sequences and the book view](sql/diagnostics/reviewed_catalogue_fingerprints.sql), including author records and credits, across the round trip. Review the diagnostic reports in the working directory before publication.
5. On success the output directory contains the dump and its verified, basename-relative SHA-256 file. A fresh export can have a different archive timestamp and checksum. Keep each dump with its own checksum and preserve both earlier snapshots.

### Reproduce the review from the historical snapshot (optional)

Use a separate, disposable PostgreSQL 17 cluster for replay. The scripts check specific starting states. Running every SQL file alphabetically would mix previews, writes and checks.

1. [Replay the author and source review](scripts/bash/replay_editorial_review_offline.sh) from the historical 2,509-record snapshot through step 18. This Bash script takes the PostgreSQL 17 binary directory and a new scratch directory. It uses Python 3 and single-user PostgreSQL. Run it as a non-root user on Linux with the `C.utf8` locale available.
2. The [deduplication checkpoint script](scripts/bash/rebuild_dedup_checkpoint.sh) requires a separately verified **2,496-record** archive and stops at step 113. The [Fuhrmann checkpoint script](scripts/bash/rebuild_fuhrmann_checkpoint.sh) is an alternative starting from that same archive and stops at step 172. Neither accepts the historical 2,509-record snapshot as its starting state. The 2,496-record checkpoint is a distinct intermediate artefact; do not substitute the final 2,310-record dump.
3. For the remaining steps, follow the [execution log](logs/execution_log.md) in numerical order from the chosen checkpoint. The [review runner](scripts/bash/review_print_cases.sh) uses the isolated database `zuily_merge_test` on port 55439. Its `verify` mode **applies and commits changes** after a rollback preview. Use it only on a trusted local test machine.
4. Run the [database validation checks](sql/10_validate_database.sql) and the [duplicate audit](scripts/bash/audit_tauvel_checkpoint.sh) against the test cluster. Compare the counts with the [final report](data/review/deduplication-status-2026-12-20.md).

To replay steps 71–213 after [the Dubuc rebuild](scripts/bash/rebuild_dubuc_test.sh), run `bash scripts/bash/review_print_cases.sh /usr/lib/postgresql/17/bin /path/to/stopped-step-70-cluster apply71-213`. This **commits each step** on the disposable cluster. The [step 173 decision](sql/data/173_fuhrmann.inc) uses different wording from the [archived run](logs/rehearsals/173/data/173_fuhrmann.inc) in the note on record 669 and the archive entry for 2699. For the published fingerprints and step 320 export, start from the step 213 dump.

The [execution-log guide](logs/README.md) explains the provenance of the historical log and the limits of early entries.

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

In the diagram, **A → B means study A before B**. It shows up to two levels of prerequisites. The SQL table records the same relationship as `book_id = B` and `prerequisite_id = A`. The step 320 archive has no dependencies. After verifying the restore, optionally apply [step 321 for analysis and topology](docs/321_analysis_topology.md) to add two essential prerequisites and four recommended readings across seven editions. The guide includes sources, preview, tests and undo.

After 321, [step 322 for algebra and number theory](docs/322_algebra.md) adds five links, including a complex analysis prerequisite for two chapters of Ireland and Rosen. Together the two steps cover 12 books with four essential links and seven recommendations. Undo 322 first if reversing both steps.

[Step 323 for combinatorics, probability and statistics](docs/323_probability.md) adds six links after 322. Introductory probability leads separately to statistics and to advanced probability. The combined graph has 17 direct links (seven essential and ten recommended) across 17 books. Reverse the steps in order 323, 322, 321.

[Step 324 for numerical analysis and optimization](docs/324_numerical_optimization.md) adds five links after 323. The clean graph has 22 direct links (eight essential and fourteen recommended) and 53 reachable pairs. The downloadable dump is still step 320; replay 321–324 in order and undo in reverse order.

Edit the [Draw.io source](data/drawio/mathematics-roadmap.drawio) in [diagrams.net](https://app.diagrams.net/), export the [SVG](data/svg/mathematics-roadmap.drawio.svg), and update the [topic list](data/md/mathematics-roadmap-topics.md) alongside it.

## Sources and development

The [original documents](data/original) include PDF and HTML bibliographies. ChatGPT and Microsoft Copilot assisted with extraction and normalisation. People review the [CSV data](data/csv), [repaired files](data/csv_repaired), edition decisions and prerequisite relationships.

For an independent import experiment, start with an empty database. Run the [top-level SQL scripts](sql) 01–08 in order, stage CSV files with the [importer](scripts/python/import_csv.py), then run the [loader](sql/09_load_books_from_import.sql) and [validation checks](sql/10_validate_database.sql). This builds the initial schema. It does not reproduce the editorial review.

- [Database design and import mapping](docs/database_design.md)
- [Schema migrations](sql/migrations) and [data corrections](sql/data)
- [Backup helper](scripts/powershell/backup_database.ps1), [schema tests](scripts/powershell/test_schema.ps1) and [README link checker](scripts/powershell/check_readme_links.ps1)
- [Contribution and logging instructions](AGENTS.md)
