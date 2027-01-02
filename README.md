# French Agrégation Mathematics Bibliography

A catalogue of books for the French agrégation de mathématiques, with source citations, inventory and study prerequisites.

[Browse topics and books](data/md/mathematics-roadmap-topics.md) · [Study roadmap](data/svg/mathematics-roadmap.drawio.svg) · [Project wiki](https://wiki.invariant.fun/doku.php?id=mathematique)

## Which catalogue do I get?

The explorer follows [the manifest on main](https://github.com/arm-x64/agregation-bibliography/blob/main/catalogue-latest.json).
Keep `work` for historical revisions. See [how to publish and verify the next checkpoint](docs/catalogue_guide.md#publish-from-main).

**[Download the enriched PostgreSQL 17 dump (step 438)](dump/agregation-enriched-2320-438.dump)** · [SHA-256](dump/agregation-enriched-2320-438.dump.sha256)

It contains 2,320 books, 1,222 authors, 3,884 contributor links, 3,221 citations and 564 inventory rows (1,236 recorded copies). Step 438 [adds 16 edition labels](docs/438_metadata.md) without changing the graph, subjects or inventory. [Earlier snapshots](docs/catalogue_guide.md#historical-checkpoints-and-review) remain available for replay.
[ISBN completion report](docs/385_isbn_completion.md): 192 identifiers added (795 total), 1,525 documented holds, zero active queue entries at the close of the ISBN-only cycle. A new [date and edition review queue](data/review/date-edition-queue-438.csv) tracks newly evidenced metadata.

[Step 329](docs/329_candidates.md) adds four print editions after the [six in step 326](docs/326_candidates.md). The diagram specifies no editions. The original Pinsky title remains uncertain. [Latest manifest](catalogue-latest.json) · [23 fingerprints](dump/agregation-enriched-2320-438.fingerprints.txt)

For the study graph **before subject enrichment**, use [checkpoint 327](dump/agregation-enriched-2316-327.dump) (2,316 books, 3,217 citations and 32 dependencies). [SHA-256](dump/agregation-enriched-2316-327.dump.sha256) · [23 fingerprints](dump/agregation-enriched-2316-327.fingerprints.txt) · [Historical manifest](dump/catalogue-327.json) · [Restore and verify 327](docs/catalogue_guide.md#restore-and-verify-step-327)

## Restore the enriched catalogue

Run from the repository root against a local PostgreSQL 17 server. Use an unused database name and a role allowed to create databases. Check connection settings first.

```bash
set -o pipefail
(cd dump && sha256sum -c agregation-enriched-2320-438.dump.sha256) &&
createdb -T template0 agregation_enriched_438 &&
pg_restore --single-transaction --no-owner --no-acl \
  -d agregation_enriched_438 dump/agregation-enriched-2320-438.dump &&
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_438 \
  -f scripts/tests/438_metadata.sql \
  -f scripts/tests/337_subjects.sql \
  -f scripts/tests/338_dependency_cycles.sql \
  -f sql/10_validate_database.sql \
  -f sql/diagnostics/audit_metadata_final_checkpoint.sql &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_438 \
  -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
  cmp dump/agregation-enriched-2320-438.fingerprints.txt -
```

The graph test rolls back its trial writes. It expects 267 reachable pairs and depth 6. The final comparison is silent on success. Browse `public.book` in DBeaver or pgAdmin. To check the published dump against a fresh replay, [rebuild step 438 from step 437](docs/catalogue_guide.md#rebuild-step-438-from-step-437).

## Study roadmap

[Open the diagram](data/svg/mathematics-roadmap.drawio.svg) · [Draw.io source](data/drawio/mathematics-roadmap.drawio)

A → B means study A before B (`book_id = B`, `prerequisite_id = A`). The dump already includes all fourteen graph steps below. **Do not reapply them.** To replay them in order, start with the [step 320 restore](docs/catalogue_guide.md#restore-step-320-for-replay).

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
| [336](docs/336_study_paths.md) | Probability, statistics, Markov chains and stochastic calculus |
| [337](docs/337_study_paths.md) | Measure, functional analysis, operators and distributions |
| [338](docs/338_study_paths.md) | Differential forms, algebraic topology and Riemann surfaces |

The graph has **107 direct dependencies** (50 essential, 57 recommended), 267 reachable pairs, maximum depth 6 and no cycles. To return to 437, run the [metadata undo](sql/data/438_metadata_undo.sql) on a copy and compare the [437 fingerprints](dump/agregation-enriched-2320-437.fingerprints.txt). No graph change was made in steps 339–438.

### Subject coverage

[Step 328](docs/328_subjects.md) fills the 13 missing subjects among the 28 linked books. [331](docs/331_subjects.md) raises coverage to 748 classified books. [332](docs/332_subjects.md) raises it to 1,095, [333](docs/333_subjects.md) to 1,808, [334](docs/334_subjects.md) to 1,970, [335](docs/335_subjects.md) to 2,066, [336](docs/336_subjects.md) to 2,217, and [337](docs/337_subjects.md) to **2,256 classified and 64 without a subject**. Step 336’s 129 generalist classifications use the explicit subject “Mathématiques générales”; unresolved references remain without a subject. The [64 unresolved references](data/review/domaines-337-hold.csv) are documented individually. [338](docs/338_metadata.md) filled 14 ISBNs and one year; [339](docs/339_metadata.md) filled 13 ISBNs; [340](docs/340_metadata.md) adds four ISBNs and nine editions; [341](docs/341_metadata.md) adds six ISBNs, three years and six editions; [342](docs/342_metadata.md) adds 24 ISBNs; [343](docs/343_metadata.md) adds 8 ISBNs; [344](docs/344_metadata.md) adds 16 ISBNs; [345](docs/345_metadata.md) adds 12 ISBNs; [346](docs/346_metadata.md) adds 6 ISBNs; [347](docs/347_metadata.md) adds 5 ISBNs; [348](docs/348_metadata.md) adds 5 ISBNs; [349](docs/349_metadata.md) adds 7 ISBNs; [350](docs/350_metadata.md) adds 6 ISBNs; [351](docs/351_metadata.md) adds 4 ISBNs; [352](docs/352_metadata.md) adds 2 ISBNs; [353](docs/353_metadata.md) adds 5 ISBNs; [354](docs/354_metadata.md) adds 8 ISBNs; [355](docs/355_metadata.md) adds 3 ISBNs; [356](docs/356_metadata.md) adds 3 ISBNs; [357](docs/357_metadata.md) adds 3 ISBNs; [358](docs/358_metadata.md) adds 4 ISBNs; [359](docs/359_metadata.md) adds 2 ISBNs; [360](docs/360_metadata.md) adds 1 ISBN; [362](docs/362_metadata.md) adds 5 ISBNs; [363](docs/363_metadata.md) adds 4 ISBNs; [365](docs/365_metadata.md) adds 1 ISBN; [366](docs/366_metadata.md) adds 2 ISBNs; [368](docs/368_metadata.md) adds 3 ISBNs; [369](docs/369_metadata.md) adds 2 ISBNs; [370](docs/370_metadata.md) adds 1 ISBN; [371](docs/371_metadata.md) adds 8 ISBNs; [372](docs/372_metadata.md) adds 5 ISBNs; [373](docs/373_metadata.md) adds 4 ISBNs; [374](docs/374_metadata.md) adds 10 ISBNs; [375](docs/375_metadata.md) adds 7 ISBNs; [376](docs/376_metadata.md) adds 3 ISBNs; [377](docs/377_metadata.md) adds 2 ISBNs; [378](docs/378_metadata.md) adds 1 ISBN; [379](docs/379_metadata.md) adds 2 ISBNs; [380](docs/380_metadata.md) adds 4 ISBNs; [381](docs/381_metadata.md) adds 1 ISBN; [382](docs/382_metadata.md) adds 1 ISBN; [383](docs/383_metadata.md) adds 1 ISBN; [384](docs/384_metadata.md) adds 1 ISBN; [386](docs/386_metadata.md) adds 90 years and 25 editions; [387](docs/387_metadata.md) adds 1 publication years and 14 edition labels; [388](docs/388_metadata.md) adds 35 publication years and 3 edition labels; [389](docs/389_metadata.md) adds 1 publication years and 9 edition labels; [390](docs/390_metadata.md) adds 5 publication years and 13 edition labels; [391](docs/391_metadata.md) adds 3 publication years and 10 edition labels; [392](docs/392_metadata.md) adds 5 publication years and 7 edition labels; [393](docs/393_metadata.md) adds 25 publication years and 2 edition labels; [394](docs/394_metadata.md) adds 12 publication years and 1 edition labels; [395](docs/395_metadata.md) adds 17 publication years; [396](docs/396_metadata.md) adds 22 publication years; [397](docs/397_metadata.md) adds 18 publication years; [398](docs/398_metadata.md) adds 1 ISBNs, 3 publication years, and 11 edition labels; [399](docs/399_metadata.md) adds 6 publication years and 6 edition labels; [400](docs/400_metadata.md) adds 3 publication years and 3 edition labels; [401](docs/401_metadata.md) adds 1 publication years and 6 edition labels; [402](docs/402_metadata.md) adds 1 publication years and 9 edition labels; [403](docs/403_metadata.md) adds 7 edition labels; [404](docs/404_metadata.md) adds 2 publication years and 5 edition labels; [405](docs/405_metadata.md) adds 2 publication years and 7 edition labels; [406](docs/406_metadata.md) adds 3 publication years and 5 edition labels; [407](docs/407_metadata.md) adds 3 publication years and 6 edition labels; [408](docs/408_metadata.md) adds 5 publication years and 3 edition labels; [409](docs/409_metadata.md) adds 2 publication years and 6 edition labels; [410](docs/410_metadata.md) adds 9 edition labels; [411](docs/411_metadata.md) adds 1 publication years and 8 edition labels; [412](docs/412_metadata.md) adds 2 publication years and 7 edition labels; [413](docs/413_metadata.md) adds 1 publication years and 9 edition labels; [414](docs/414_metadata.md) adds 15 edition labels; [415](docs/415_metadata.md) adds 10 edition labels; [416](docs/416_metadata.md) adds 6 edition labels; [417](docs/417_metadata.md) adds 9 edition labels; [418](docs/418_metadata.md) adds 7 edition labels; [419](docs/419_metadata.md) adds 5 edition labels; [420](docs/420_metadata.md) adds 1 publication year; [421](docs/421_metadata.md) adds 12 edition labels; [422](docs/422_metadata.md) adds 2 publication years and 1 edition label; [423](docs/423_metadata.md) adds 3 edition labels; [424](docs/424_metadata.md) adds 3 edition labels; [425](docs/425_metadata.md) adds 1 publication year; [426](docs/426_metadata.md) adds 6 edition labels; [427](docs/427_metadata.md) adds 4 edition labels; [428](docs/428_metadata.md) adds 6 edition labels; [429](docs/429_metadata.md) adds 3 publication years and 4 edition labels; [430](docs/430_metadata.md) adds 5 edition labels; [431](docs/431_metadata.md) adds 4 edition labels; [432](docs/432_metadata.md) adds 8 edition labels; [433](docs/433_metadata.md) adds 6 edition labels; [434](docs/434_metadata.md) adds 8 edition labels; [435](docs/435_metadata.md) adds 12 edition labels; [436](docs/436_metadata.md) adds 9 edition labels; [437](docs/437_metadata.md) adds 14 edition labels; [438](docs/438_metadata.md) adds 16 edition labels, for **796 recorded ISBNs, 1,268 publication years and 724 edition labels**. [Reviewed 438 CSV](data/review/editions-438.csv) · [Publication test log](logs/metadata/438_execution.md) · [Duplicate review](docs/341_duplicate_audit.md) · [ISBN review queue](data/review/isbn-queue-398.csv) · [Historical ISBN queue 384](data/review/isbn-queue-384.csv) · [Wrapped citation audit](docs/384_wrapped_citations_audit.md) · [Precise qualifiers audit](docs/383_precise_qualifiers_audit.md) · [Live bibliography audit](docs/382_live_bibliography_audit.md) · [Complementary link audit](docs/381_complementary_links_audit.md) · [Source link audit](docs/380_source_link_audit.md) · [Identifier audit](docs/379_identifier_audit.md) · [Publisher audit](docs/378_publisher_authority_audit.md) · [Source qualifier audit](docs/378_source_discriminator_audit.md) · [Foreign authority audit](docs/376_foreign_authority_audit.md) · [Direct catalogue audit](docs/375_direct_catalogue_audit.md) · [Evidence audit](docs/374_evidence_audit.md) · [Fourth authority audit](docs/374_authority_audit.md) · [Dated references audit](docs/373_dated_audit.md) · [Third authority audit](docs/373_authority_audit.md) · [Digital audit](docs/372_digital_audit.md) · [Second authority audit](docs/372_authority_audit.md) · [Archive audit](docs/371_archive_audit.md) · [Authority audit](docs/371_authority_audit.md) · [Review 367 (no catalogue changes)](docs/367_metadata.md) · [Review 364 (no catalogue changes)](docs/364_metadata.md) · [Review 361 (no catalogue changes)](docs/361_metadata.md)

## Sources and development

- [Original bibliographies](data/original) · [CSV](data/csv) · [Repaired CSV](data/csv_repaired)
- [Database design](docs/database_design.md) · [Migrations](sql/migrations) · [Data corrections](sql/data)
- [Deduplication results](data/review/deduplication-status-2026-12-20.md) · [Metadata and edition notes](data/review/duplicate_edition_holds.md) · [Execution logs](logs/README.md)
- [Catalogue guide](docs/catalogue_guide.md) · [Contribution instructions](AGENTS.md)

ChatGPT and Microsoft Copilot assisted with extraction and normalisation; catalogue and prerequisite decisions are reviewed against source evidence.
