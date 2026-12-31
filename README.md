# French Agrégation Mathematics Bibliography

A catalogue of books for the French agrégation de mathématiques, with source citations, inventory and study prerequisites.

[Browse topics and books](data/md/mathematics-roadmap-topics.md) · [Study roadmap](data/svg/mathematics-roadmap.drawio.svg) · [Project wiki](https://wiki.invariant.fun/doku.php?id=mathematique)

## Which catalogue do I get?

**[Download the enriched PostgreSQL 17 dump (step 326)](dump/agregation-enriched-2316-326.dump)** · [SHA-256](dump/agregation-enriched-2316-326.dump.sha256)

It contains 2,316 books, 1,214 authors, 3,876 contributor links, 3,217 citations and 564 inventory rows (1,236 recorded copies). It includes the study prerequisites through step 325. [Earlier snapshots](docs/catalogue_guide.md#historical-checkpoints-and-review) remain available for replay.

[Step 326](docs/326_candidates.md) is already included. It adds six reviewed print editions. The four uncertain candidates remain under review. [Latest manifest](catalogue-latest.json) · [23 fingerprints](dump/agregation-enriched-2316-326.fingerprints.txt)

## Restore the enriched catalogue

Run from the repository root against a local PostgreSQL 17 server. Use an unused database name and a role allowed to create databases. Check connection settings first.

```bash
set -o pipefail
(cd dump && sha256sum -c agregation-enriched-2316-326.dump.sha256) &&
createdb -T template0 agregation_enriched_326 &&
pg_restore --single-transaction --no-owner --no-acl \
  -d agregation_enriched_326 dump/agregation-enriched-2316-326.dump &&
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_326 \
  -f sql/diagnostics/verify_326_catalogue.sql \
  -f sql/10_validate_database.sql \
  -f sql/diagnostics/audit_metadata_final_checkpoint.sql &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_326 \
  -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
  cmp dump/agregation-enriched-2316-326.fingerprints.txt -
```

Browse the `public.book` view in DBeaver or pgAdmin. To check the published dump against a fresh replay, [rebuild step 326 from step 325](docs/catalogue_guide.md#rebuild-step-326-from-step-325). The [catalogue guide](docs/catalogue_guide.md) also covers earlier snapshots, metadata audits and linked author editing.

## Study roadmap

[Open the diagram](data/svg/mathematics-roadmap.drawio.svg) · [Draw.io source](data/drawio/mathematics-roadmap.drawio)

A → B means study A before B (`book_id = B`, `prerequisite_id = A`). The dump already includes all five steps below. **Do not reapply them.** To replay them in order, start with the [step 320 restore](docs/catalogue_guide.md#restore-step-320-for-replay).

| Step | Topic |
| --- | --- |
| [321](docs/321_analysis_topology.md) | Analysis and topology |
| [322](docs/322_algebra.md) | Algebra and number theory |
| [323](docs/323_probability.md) | Combinatorics, probability and statistics |
| [324](docs/324_numerical_optimization.md) | Numerical analysis and optimization |
| [325](docs/325_differential_equations.md) | Linear algebra, ODEs and PDEs |

Combined: **24 direct dependencies** (8 essential, 16 recommended), 68 reachable pairs, maximum depth 6, no cycles. Each guide includes sources, preview, apply, tests and undo. Undo in reverse order (326 → 321). Step 325 adds Lang → Demailly → Allaire as two recommendations.

**After restoring and verifying the 326 dump**, apply [step 327](docs/327_study_paths.md) separately to connect the six new editions. It adds six essential links and two recommendations, bringing the graph to 32 direct dependencies and 80 reachable pairs. Undo 327 before undoing 326.

### Subject coverage after step 327

[Step 328](docs/328_subjects.md) fills the 13 missing subjects among the 28 linked books. It brings the catalogue to 674 books with a subject and 1,642 without one. Apply it separately after 327 and undo it first. [Reviewed CSV](data/review/domaines-328.csv) · [Test log](logs/metadata/328_execution.md)

## Sources and development

- [Original bibliographies](data/original) · [CSV](data/csv) · [Repaired CSV](data/csv_repaired)
- [Database design](docs/database_design.md) · [Migrations](sql/migrations) · [Data corrections](sql/data)
- [Deduplication results](data/review/deduplication-status-2026-12-20.md) · [Metadata and edition notes](data/review/duplicate_edition_holds.md) · [Execution logs](logs/README.md)
- [Catalogue guide](docs/catalogue_guide.md) · [Contribution instructions](AGENTS.md)

ChatGPT and Microsoft Copilot assisted with extraction and normalisation; catalogue and prerequisite decisions are reviewed against source evidence.
