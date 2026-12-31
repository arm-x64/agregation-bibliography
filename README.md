# French Agrégation Mathematics Bibliography

A catalogue of books for the French agrégation de mathématiques, with source citations, inventory and study prerequisites.

[Browse topics and books](data/md/mathematics-roadmap-topics.md) · [Study roadmap](data/svg/mathematics-roadmap.drawio.svg) · [Project wiki](https://wiki.invariant.fun/doku.php?id=mathematique)

## Which catalogue do I get?

**[Download the enriched PostgreSQL 17 dump (step 329)](dump/agregation-enriched-2320-329.dump)** · [SHA-256](dump/agregation-enriched-2320-329.dump.sha256)

It contains 2,320 books, 1,222 authors, 3,884 contributor links, 3,221 citations and 564 inventory rows (1,236 recorded copies). It includes the study prerequisites through step 327. [Earlier snapshots](docs/catalogue_guide.md#historical-checkpoints-and-review) remain available for replay.

[Step 329](docs/329_candidates.md) adds four print editions after the [six in step 326](docs/326_candidates.md). The diagram specifies no editions. The original Pinsky title remains uncertain. [Latest manifest](catalogue-latest.json) · [23 fingerprints](dump/agregation-enriched-2320-329.fingerprints.txt)

For the study graph **before subject enrichment**, use [checkpoint 327](dump/agregation-enriched-2316-327.dump) (2,316 books, 3,217 citations and 32 dependencies). [SHA-256](dump/agregation-enriched-2316-327.dump.sha256) · [23 fingerprints](dump/agregation-enriched-2316-327.fingerprints.txt) · [Historical manifest](dump/catalogue-327.json) · [Restore and verify 327](docs/catalogue_guide.md#restore-and-verify-step-327)

## Restore the enriched catalogue

Run from the repository root against a local PostgreSQL 17 server. Use an unused database name and a role allowed to create databases. Check connection settings first.

```bash
set -o pipefail
(cd dump && sha256sum -c agregation-enriched-2320-329.dump.sha256) &&
createdb -T template0 agregation_enriched_329 &&
pg_restore --single-transaction --no-owner --no-acl \
  -d agregation_enriched_329 dump/agregation-enriched-2320-329.dump &&
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_329 \
  -f sql/diagnostics/verify_329_catalogue.sql \
  -f sql/10_validate_database.sql \
  -f sql/diagnostics/audit_metadata_final_checkpoint.sql &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_329 \
  -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
  cmp dump/agregation-enriched-2320-329.fingerprints.txt -
```

Browse the `public.book` view in DBeaver or pgAdmin. To check the published dump against a fresh replay, [rebuild step 329 from step 326](docs/329_candidates.md#reproduire-et-annuler). The [catalogue guide](docs/catalogue_guide.md) also covers earlier snapshots, metadata audits and linked author editing.

## Study roadmap

[Open the diagram](data/svg/mathematics-roadmap.drawio.svg) · [Draw.io source](data/drawio/mathematics-roadmap.drawio)

A → B means study A before B (`book_id = B`, `prerequisite_id = A`). The dump already includes all six graph steps below. **Do not reapply them.** To replay them in order, start with the [step 320 restore](docs/catalogue_guide.md#restore-step-320-for-replay).

| Step | Topic |
| --- | --- |
| [321](docs/321_analysis_topology.md) | Analysis and topology |
| [322](docs/322_algebra.md) | Algebra and number theory |
| [323](docs/323_probability.md) | Combinatorics, probability and statistics |
| [324](docs/324_numerical_optimization.md) | Numerical analysis and optimization |
| [325](docs/325_differential_equations.md) | Linear algebra, ODEs and PDEs |
| [327](docs/327_study_paths.md) | Study paths for the six editions added in step 326 |

The step 329 dump has **32 direct dependencies** (14 essential, 18 recommended), 80 reachable pairs, maximum depth 6 and no cycles.

After restoring 329, [apply step 330](docs/330_study_paths.md) to connect books 3211–3214. This separate migration brings the graph to **38 direct dependencies** (19 essential, 19 recommended) and 90 reachable pairs. Undo 330 first if applied, then [329](docs/329_candidates.md#reproduire-et-annuler), 328, 327 and 326.

### Subject coverage after step 327

[Step 328](docs/328_subjects.md) fills the 13 missing subjects among the 28 linked books. It brings the catalogue to 674 books with a subject. Step 329 adds four more with a subject, for 678 classified books and 1,642 without one. Both steps are included in the download. [Reviewed CSV](data/review/domaines-328.csv) · [Test log](logs/metadata/328_execution.md)

## Sources and development

- [Original bibliographies](data/original) · [CSV](data/csv) · [Repaired CSV](data/csv_repaired)
- [Database design](docs/database_design.md) · [Migrations](sql/migrations) · [Data corrections](sql/data)
- [Deduplication results](data/review/deduplication-status-2026-12-20.md) · [Metadata and edition notes](data/review/duplicate_edition_holds.md) · [Execution logs](logs/README.md)
- [Catalogue guide](docs/catalogue_guide.md) · [Contribution instructions](AGENTS.md)

ChatGPT and Microsoft Copilot assisted with extraction and normalisation; catalogue and prerequisite decisions are reviewed against source evidence.
