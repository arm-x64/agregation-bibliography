# French Agrégation Mathematics Bibliography

A catalogue of books for the French agrégation de mathématiques, with source citations, inventory and study prerequisites.

[Browse topics and books](data/md/mathematics-roadmap-topics.md) · [Study roadmap](data/svg/mathematics-roadmap.drawio.svg) · [Project wiki](https://wiki.invariant.fun/doku.php?id=mathematique)

## Which catalogue do I get?

**[Download the enriched PostgreSQL 17 dump (step 320)](dump/agregation-enriched-2310-320.dump)** · [SHA-256](dump/agregation-enriched-2310-320.dump.sha256)

It contains 2,310 books, 1,203 authors, 3,865 contributor links, 3,211 citations and 564 inventory rows (1,236 recorded copies). Steps 214–320 are already included. The [historical step 213 dump](dump/agregation-reviewed-2310.dump) ([SHA-256](dump/agregation-reviewed-2310.dump.sha256)) has the same book count but older metadata.

## Restore the enriched catalogue

Run from the repository root against a local PostgreSQL 17 server. Use an unused database name and a role allowed to create databases. Check connection settings first.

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

Browse the `public.book` view in DBeaver or pgAdmin. [Catalogue guide](docs/catalogue_guide.md) covers the earlier snapshots, reproducible export, metadata audit, replay and linked author editing.

## Study roadmap

[Open the diagram](data/svg/mathematics-roadmap.drawio.svg) · [Draw.io source](data/drawio/mathematics-roadmap.drawio)

A → B means study A before B (`book_id = B`, `prerequisite_id = A`). Step 320 has no dependencies; apply these optional migrations **in order** after restoring and verifying it:

| Step | Topic |
| --- | --- |
| [321](docs/321_analysis_topology.md) | Analysis and topology |
| [322](docs/322_algebra.md) | Algebra and number theory |
| [323](docs/323_probability.md) | Combinatorics, probability and statistics |
| [324](docs/324_numerical_optimization.md) | Numerical analysis and optimization |

Combined: **22 direct dependencies** (8 essential, 14 recommended), 53 reachable pairs, no cycles. Each guide includes sources, preview, apply, tests and undo. Undo in reverse order (324 → 321).

## Sources and development

- [Original bibliographies](data/original) · [CSV](data/csv) · [Repaired CSV](data/csv_repaired)
- [Database design](docs/database_design.md) · [Migrations](sql/migrations) · [Data corrections](sql/data)
- [Deduplication results](data/review/deduplication-status-2026-12-20.md) · [Metadata and edition notes](data/review/duplicate_edition_holds.md) · [Execution logs](logs/README.md)
- [Catalogue guide](docs/catalogue_guide.md) · [Contribution instructions](AGENTS.md)

ChatGPT and Microsoft Copilot assisted with extraction and normalisation; catalogue and prerequisite decisions are reviewed against source evidence.
