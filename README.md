# French Agrégation Mathematics Bibliography

A catalogue of books for the French agrégation de mathématiques, with source citations, inventory and study prerequisites.

[Browse topics and books](data/md/mathematics-roadmap-topics.md) · [Study roadmap](data/svg/mathematics-roadmap.drawio.svg) · [Project wiki](https://wiki.invariant.fun/doku.php?id=mathematique)

## Which catalogue do I get?

The explorer follows [the manifest on main](https://github.com/arm-x64/agregation-bibliography/blob/main/catalogue-latest.json).
Keep `work` for historical revisions. See [how to publish and verify the next checkpoint](docs/catalogue_guide.md#publish-from-main).

**[Download the enriched PostgreSQL 17 dump (step 335)](dump/agregation-enriched-2320-335.dump)** · [SHA-256](dump/agregation-enriched-2320-335.dump.sha256)

It contains 2,320 books, 1,222 authors, 3,884 contributor links, 3,221 citations and 564 inventory rows (1,236 recorded copies). Step 335 [classifies 96 more books](docs/335_subjects.md) and [adds ten study prerequisites](docs/335_study_paths.md) in series, complex analysis and Fourier. [Earlier snapshots](docs/catalogue_guide.md#historical-checkpoints-and-review) remain available for replay.

[Step 329](docs/329_candidates.md) adds four print editions after the [six in step 326](docs/326_candidates.md). The diagram specifies no editions. The original Pinsky title remains uncertain. [Latest manifest](catalogue-latest.json) · [23 fingerprints](dump/agregation-enriched-2320-335.fingerprints.txt)

For the study graph **before subject enrichment**, use [checkpoint 327](dump/agregation-enriched-2316-327.dump) (2,316 books, 3,217 citations and 32 dependencies). [SHA-256](dump/agregation-enriched-2316-327.dump.sha256) · [23 fingerprints](dump/agregation-enriched-2316-327.fingerprints.txt) · [Historical manifest](dump/catalogue-327.json) · [Restore and verify 327](docs/catalogue_guide.md#restore-and-verify-step-327)

## Restore the enriched catalogue

Run from the repository root against a local PostgreSQL 17 server. Use an unused database name and a role allowed to create databases. Check connection settings first.

```bash
set -o pipefail
(cd dump && sha256sum -c agregation-enriched-2320-335.dump.sha256) &&
createdb -T template0 agregation_enriched_335 &&
pg_restore --single-transaction --no-owner --no-acl \
  -d agregation_enriched_335 dump/agregation-enriched-2320-335.dump &&
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_335 \
  -f scripts/tests/335_combined.sql \
  -f scripts/tests/335_subjects.sql \
  -f scripts/tests/335_dependency_cycles.sql \
  -f sql/10_validate_database.sql \
  -f sql/diagnostics/audit_metadata_final_checkpoint.sql &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_335 \
  -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
  cmp dump/agregation-enriched-2320-335.fingerprints.txt -
```

The graph test rolls back its trial writes. It expects 173 reachable pairs and depth 6. The final comparison is silent on success. Browse `public.book` in DBeaver or pgAdmin. To check the published dump against a fresh replay, [rebuild step 335 from step 334](docs/catalogue_guide.md#rebuild-step-335-from-step-334).

## Study roadmap

[Open the diagram](data/svg/mathematics-roadmap.drawio.svg) · [Draw.io source](data/drawio/mathematics-roadmap.drawio)

A → B means study A before B (`book_id = B`, `prerequisite_id = A`). The dump already includes all eleven graph steps below. **Do not reapply them.** To replay them in order, start with the [step 320 restore](docs/catalogue_guide.md#restore-step-320-for-replay).

| Step | Topic |
| --- | --- |
| [321](docs/321_analysis_topology.md) | Analysis and topology |
| [322](docs/322_algebra.md) | Algebra and number theory |
| [323](docs/323_probability.md) | Combinatorics, probability and statistics |
| [324](docs/324_numerical_optimization.md) | Numerical analysis and optimization |
| [325](docs/325_differential_equations.md) | Linear algebra, ODEs and PDEs |
| [327](docs/327_study_paths.md) | Study paths for the six editions added in step 326 |
| [330](docs/330_study_paths.md) | Study paths for the four editions added in step 329 |
| [332](docs/332_study_paths.md) | Affine, projective and differential geometry |
| [333](docs/333_study_paths.md) | Discrete mathematics, proofs, computability and algorithms |
| [334](docs/334_study_paths.md) | Arithmetic, fields, Galois theory and cryptography |
| [335](docs/335_study_paths.md) | Series, complex analysis, Fourier and applications |

The graph has **76 direct dependencies** (35 essential, 41 recommended), 173 reachable pairs, maximum depth 6 and no cycles. To return to 334, run the [graph undo](sql/data/335_study_paths_undo.sql) then the [subject undo](sql/data/335_subjects_undo.sql) on a copy and compare the [334 fingerprints](dump/agregation-enriched-2320-334.fingerprints.txt).

### Subject coverage

[Step 328](docs/328_subjects.md) fills the 13 missing subjects among the 28 linked books. [331](docs/331_subjects.md) raises coverage to 748 classified books. [332](docs/332_subjects.md) raises it to 1,095, [333](docs/333_subjects.md) to 1,808, [334](docs/334_subjects.md) to 1,970, and [335](docs/335_subjects.md) to **2,066 classified and 254 without a subject**. Existing metadata stays intact. [Reviewed 335 CSV](data/review/domaines-335.csv) · [Combined test log](logs/metadata/335_execution.md)

## Sources and development

- [Original bibliographies](data/original) · [CSV](data/csv) · [Repaired CSV](data/csv_repaired)
- [Database design](docs/database_design.md) · [Migrations](sql/migrations) · [Data corrections](sql/data)
- [Deduplication results](data/review/deduplication-status-2026-12-20.md) · [Metadata and edition notes](data/review/duplicate_edition_holds.md) · [Execution logs](logs/README.md)
- [Catalogue guide](docs/catalogue_guide.md) · [Contribution instructions](AGENTS.md)

ChatGPT and Microsoft Copilot assisted with extraction and normalisation; catalogue and prerequisite decisions are reviewed against source evidence.
