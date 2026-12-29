# French Agrégation Mathematics Bibliography

A catalogue of books for the French agrégation de mathématiques, with source citations, inventory and study prerequisites.

[Browse topics and books](data/md/mathematics-roadmap-topics.md) · [Study roadmap](data/svg/mathematics-roadmap.drawio.svg) · [Project wiki](https://wiki.invariant.fun/doku.php?id=mathematique)

## Which catalogue do I get?

**[Download the enriched PostgreSQL 17 dump (step 324)](dump/agregation-enriched-2310-324.dump)** · [SHA-256](dump/agregation-enriched-2310-324.dump.sha256)

It contains 2,310 books, 1,203 authors, 3,865 contributor links, 3,211 citations and 564 inventory rows (1,236 recorded copies). It includes the study prerequisites through step 324. [Earlier snapshots](docs/catalogue_guide.md#historical-checkpoints-and-review) remain available for replay.

## Restore the enriched catalogue

Run from the repository root against a local PostgreSQL 17 server. Use an unused database name and a role allowed to create databases. Check connection settings first.

```bash
set -o pipefail
(cd dump && sha256sum -c agregation-enriched-2310-324.dump.sha256) &&
createdb -T template0 agregation_enriched_324 &&
pg_restore --single-transaction --no-owner --no-acl \
  -d agregation_enriched_324 dump/agregation-enriched-2310-324.dump &&
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_324 \
  -f sql/diagnostics/verify_324_catalogue.sql \
  -f sql/10_validate_database.sql \
  -f sql/diagnostics/audit_metadata_final_checkpoint.sql &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_324 \
  -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
  cmp dump/agregation-enriched-2310-324.fingerprints.txt -
```

Browse the `public.book` view in DBeaver or pgAdmin. To check the published dump against a fresh replay, [rebuild step 324 from step 320](docs/catalogue_guide.md#rebuild-step-324-from-step-320). The [catalogue guide](docs/catalogue_guide.md) also covers earlier snapshots, metadata audits and linked author editing.

## Study roadmap

[Open the diagram](data/svg/mathematics-roadmap.drawio.svg) · [Draw.io source](data/drawio/mathematics-roadmap.drawio)

A → B means study A before B (`book_id = B`, `prerequisite_id = A`). The dump already includes all four steps below. **Do not reapply them.** To replay them in order, start with the [step 320 restore](docs/catalogue_guide.md#restore-step-320-for-replay).

| Step | Topic |
| --- | --- |
| [321](docs/321_analysis_topology.md) | Analysis and topology |
| [322](docs/322_algebra.md) | Algebra and number theory |
| [323](docs/323_probability.md) | Combinatorics, probability and statistics |
| [324](docs/324_numerical_optimization.md) | Numerical analysis and optimization |

Combined: **22 direct dependencies** (8 essential, 14 recommended), 53 reachable pairs, maximum depth 5, no cycles. Each guide includes sources, preview, apply, tests and undo. Undo in reverse order (324 → 321).

**After restoring 324**, optionally apply [325 · Linear algebra, ODEs and PDEs](docs/325_differential_equations.md) once. It adds Lang → Demailly → Allaire as two recommendations. The resulting graph has 24 direct dependencies (8 essential, 16 recommended), 68 reachable pairs, maximum depth 6 and no cycles. Undo 325 first if applied.

## Sources and development

- [Original bibliographies](data/original) · [CSV](data/csv) · [Repaired CSV](data/csv_repaired)
- [Database design](docs/database_design.md) · [Migrations](sql/migrations) · [Data corrections](sql/data)
- [Deduplication results](data/review/deduplication-status-2026-12-20.md) · [Metadata and edition notes](data/review/duplicate_edition_holds.md) · [Execution logs](logs/README.md)
- [Catalogue guide](docs/catalogue_guide.md) · [Contribution instructions](AGENTS.md)

ChatGPT and Microsoft Copilot assisted with extraction and normalisation; catalogue and prerequisite decisions are reviewed against source evidence.
