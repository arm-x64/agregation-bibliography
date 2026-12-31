# PostgreSQL 17 checkpoint 324 export

This journal contains only the entries appended locally for this release. The first 324 build is the published archive. The second build confirms the same 23 logical fingerprints with a different archive checksum.

## 2026-12-28 13:25:41 UTC — PostgreSQL availability before checkout

- Local test host, no project database. Target work e631ecf37d93e315cd74b83f47e2a0aa99c8eb2f. PostgreSQL 17.12 host tools available from extracted Debian packages. Environment probe before reading repository instructions, from the checkout parent, with PATH prefixed by pg/usr/lib/postgresql/17/bin, PGDATA=$PWD/db, PGHOST=$PWD/socket, PGPORT=55432 and PGUSER=agent.
- SUCCESS for `initdb --no-locale -E UTF8 -A trust >init.log` on an empty private directory. FAILURE for `pg_ctl -l "$PWD/postgres.log" -o "-k $PGHOST -h '' -p $PGPORT" start` (Unix socket creation denied). `psql -d postgres -Atc 'select version()'` could not connect. No SQL ran. Unused cluster retained offline. Use the repository's authenticated loopback runner for the export.

## 2026-12-28 13:27 UTC — Independent step 320 rebuild for the 324 release

- Local isolated test on work e631ecf37d93e315cd74b83f47e2a0aa99c8eb2f. Offline Git snapshot a9cf8e3 uses the verified step 323 and 324 trees and the four files of the README update. The 320 runner below reports this local snapshot ID. Command prefix for PostgreSQL tools in this checkout is `LD_LIBRARY_PATH=$PWD/../pg/usr/lib/x86_64-linux-gnu`.

## 2026-12-28 13:27:07 UTC — Rebuild and restore metadata checkpoint 320

- Isolated PostgreSQL test, base a9cf8e3ab87e7a852999ef566735d834ef042d23. Command: `bash scripts/bash/export_metadata_checkpoint_320.sh ../pg/usr/lib/postgresql/17/bin ../rebuild320`. Private logs in /tmp/catalogue320.TEZ4NC4h.
- Tools: pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). Input: dump/agregation-reviewed-2310.dump (213).
- 2026-12-28 13:27:08 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/createdb -T template0 enriched`
- 2026-12-28 13:27:08 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/pg_restore -1 --no-owner --no-acl -d enriched dump/agregation-reviewed-2310.dump`
- 2026-12-28 13:27:08 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/diagnostics/verify_213_lelong.sql`
- 2026-12-28 13:27:09 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/diagnostics/reviewed_catalogue_fingerprints.sql`
- 2026-12-28 13:27:09 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/214_metadata_isbn.sql`
- 2026-12-28 13:27:09 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/215_metadata_isbn.sql`
- 2026-12-28 13:27:09 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/216_metadata_credits.sql`
- 2026-12-28 13:27:10 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/217_metadata_cyu_credits.sql`
- 2026-12-28 13:27:10 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/218_metadata_new_authorities.sql`
- 2026-12-28 13:27:10 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/219_metadata_source_credits.sql`
- 2026-12-28 13:27:10 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/220_metadata_full_author_lists.sql`
- 2026-12-28 13:27:10 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/221_metadata_hk_rosters.sql`
- 2026-12-28 13:27:11 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/222_metadata_hk_rosters.sql`
- 2026-12-28 13:27:11 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/223_metadata_cyu_print.sql`
- 2026-12-28 13:27:11 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/224_metadata_cyu_print.sql`
- 2026-12-28 13:27:11 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/225_metadata_dated_isbn.sql`
- 2026-12-28 13:27:11 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/226_metadata_digital_isbn.sql`
- 2026-12-28 13:27:12 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/227_metadata_dated_print.sql`
- 2026-12-28 13:27:12 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/228_metadata_dated_print.sql`
- 2026-12-28 13:27:12 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/229_metadata_dated_print.sql`
- 2026-12-28 13:27:12 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/230_metadata_partial_rosters.sql`
- 2026-12-28 13:27:12 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/231_metadata_partial_rosters.sql`
- 2026-12-28 13:27:13 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/232_metadata_albert_roster.sql`
- 2026-12-28 13:27:13 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/233_metadata_print_identifiers.sql`
- 2026-12-28 13:27:13 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/234_metadata_imprints_and_coauthors.sql`
- 2026-12-28 13:27:13 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/235_metadata_deschamps_roster.sql`
- 2026-12-28 13:27:13 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/236_metadata_dated_titles.sql`
- 2026-12-28 13:27:13 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/237_metadata_unflagged_coauthors.sql`
- 2026-12-28 13:27:14 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/238_metadata_l3_rosters.sql`
- 2026-12-28 13:27:14 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/239_metadata_cassini_lecture_credits.sql`
- 2026-12-28 13:27:14 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/240_metadata_l2_rosters.sql`
- 2026-12-28 13:27:14 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/241_metadata_dated_physical_isbn.sql`
- 2026-12-28 13:27:14 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/242_metadata_dated_physical_isbn.sql`
- 2026-12-28 13:27:15 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/243_metadata_dated_physical_isbn.sql`
- 2026-12-28 13:27:15 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/244_metadata_dated_physical_isbn.sql`
- 2026-12-28 13:27:15 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/245_metadata_dated_physical_isbn.sql`
- 2026-12-28 13:27:15 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/246_metadata_edition_identifiers.sql`
- 2026-12-28 13:27:16 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/247_metadata_edition_identifiers.sql`
- 2026-12-28 13:27:16 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/248_metadata_edition_credits.sql`
- 2026-12-28 13:27:16 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/249_metadata_historical_isbn.sql`
- 2026-12-28 13:27:16 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/250_metadata_historical_isbn.sql`
- 2026-12-28 13:27:16 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/251_metadata_historical_isbn.sql`
- 2026-12-28 13:27:17 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/252_metadata_historical_credit_corrections.sql`
- 2026-12-28 13:27:17 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/253_metadata_historical_isbn.sql`
- 2026-12-28 13:27:17 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/254_metadata_historical_isbn.sql`
- 2026-12-28 13:27:17 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/255_metadata_modern_isbn.sql`
- 2026-12-28 13:27:17 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/256_metadata_modern_isbn.sql`
- 2026-12-28 13:27:18 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/257_metadata_modern_isbn.sql`
- 2026-12-28 13:27:18 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/258_metadata_modern_isbn.sql`
- 2026-12-28 13:27:18 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/259_metadata_objectif_credits.sql`
- 2026-12-28 13:27:18 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/260_metadata_modern_isbn.sql`
- 2026-12-28 13:27:18 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/261_metadata_pearson_credits.sql`
- 2026-12-28 13:27:19 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/262_metadata_final_dated_isbn.sql`
- 2026-12-28 13:27:19 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/263_metadata_undated_imprints_preview.sql`
- 2026-12-28 13:27:19 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/263_metadata_undated_imprints.sql`
- 2026-12-28 13:27:19 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/264_metadata_verified_authority_and_isbn_preview.sql`
- 2026-12-28 13:27:20 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/264_metadata_verified_authority_and_isbn.sql`
- 2026-12-28 13:27:20 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/265_metadata_undated_imprints_and_rosters_preview.sql`
- 2026-12-28 13:27:20 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/265_metadata_undated_imprints_and_rosters.sql`
- 2026-12-28 13:27:20 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/266_metadata_dated_imprints_and_rosters_preview.sql`
- 2026-12-28 13:27:20 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/266_metadata_dated_imprints_and_rosters.sql`
- 2026-12-28 13:27:21 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/267_metadata_irems_oral_imprints_preview.sql`
- 2026-12-28 13:27:21 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/267_metadata_irems_oral_imprints.sql`
- 2026-12-28 13:27:21 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/268_metadata_classic_imprints_and_identifiers_preview.sql`
- 2026-12-28 13:27:21 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/268_metadata_classic_imprints_and_identifiers.sql`
- 2026-12-28 13:27:21 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/269_metadata_french_imprints_and_rosters_preview.sql`
- 2026-12-28 13:27:22 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/269_metadata_french_imprints_and_rosters.sql`
- 2026-12-28 13:27:22 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/270_metadata_cs_imprints_and_rosters_preview.sql`
- 2026-12-28 13:27:22 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/270_metadata_cs_imprints_and_rosters.sql`
- 2026-12-28 13:27:22 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/271_metadata_cs_original_documents_preview.sql`
- 2026-12-28 13:27:22 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/271_metadata_cs_original_documents.sql`
- 2026-12-28 13:27:23 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/272_metadata_math_imprints_preview.sql`
- 2026-12-28 13:27:23 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/272_metadata_math_imprints.sql`
- 2026-12-28 13:27:23 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/273_metadata_math_imprints_article_credit_preview.sql`
- 2026-12-28 13:27:23 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/273_metadata_math_imprints_article_credit.sql`
- 2026-12-28 13:27:23 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/274_metadata_math_imprints_preview.sql`
- 2026-12-28 13:27:24 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/274_metadata_math_imprints.sql`
- 2026-12-28 13:27:24 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/275_metadata_math_imprints_preview.sql`
- 2026-12-28 13:27:24 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/275_metadata_math_imprints.sql`
- 2026-12-28 13:27:24 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/276_metadata_math_imprints_preview.sql`
- 2026-12-28 13:27:24 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/276_metadata_math_imprints.sql`
- 2026-12-28 13:27:25 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/277_metadata_ocr_and_rosters_preview.sql`
- 2026-12-28 13:27:25 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/277_metadata_ocr_and_rosters.sql`
- 2026-12-28 13:27:25 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/278_metadata_math_imprints_and_edition_preview.sql`
- 2026-12-28 13:27:25 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/278_metadata_math_imprints_and_edition.sql`
- 2026-12-28 13:27:25 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/279_metadata_math_imprints_rosters_preview.sql`
- 2026-12-28 13:27:26 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/279_metadata_math_imprints_rosters.sql`
- 2026-12-28 13:27:26 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/280_metadata_math_imprints_preview.sql`
- 2026-12-28 13:27:26 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/280_metadata_math_imprints.sql`
- 2026-12-28 13:27:26 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/281_metadata_math_imprints_preview.sql`
- 2026-12-28 13:27:27 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/281_metadata_math_imprints.sql`
- 2026-12-28 13:27:27 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/282_metadata_math_imprints_preview.sql`
- 2026-12-28 13:27:27 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/282_metadata_math_imprints.sql`
- 2026-12-28 13:27:27 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/283_metadata_imprints_licence_chaos_preview.sql`
- 2026-12-28 13:27:27 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/283_metadata_imprints_licence_chaos.sql`
- 2026-12-28 13:27:28 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/284_metadata_cs_rosters_preview.sql`
- 2026-12-28 13:27:28 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/284_metadata_cs_rosters.sql`
- 2026-12-28 13:27:28 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/285_metadata_cs_imprints_editions_preview.sql`
- 2026-12-28 13:27:28 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/285_metadata_cs_imprints_editions.sql`
- 2026-12-28 13:27:28 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/286_metadata_math_imprints_credits_preview.sql`
- 2026-12-28 13:27:29 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/286_metadata_math_imprints_credits.sql`
- 2026-12-28 13:27:29 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/287_metadata_linked_documents_preview.sql`
- 2026-12-28 13:27:29 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/287_metadata_linked_documents.sql`
- 2026-12-28 13:27:29 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/288_metadata_remaining_linked_documents_preview.sql`
- 2026-12-28 13:27:29 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/288_metadata_remaining_linked_documents.sql`
- 2026-12-28 13:27:30 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/289_metadata_original_reference_keys_preview.sql`
- 2026-12-28 13:27:30 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/289_metadata_original_reference_keys.sql`
- 2026-12-28 13:27:30 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/290_metadata_laura_gay_bibliography_preview.sql`
- 2026-12-28 13:27:30 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/290_metadata_laura_gay_bibliography.sql`
- 2026-12-28 13:27:30 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/291_metadata_probability_and_monier_preview.sql`
- 2026-12-28 13:27:30 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/291_metadata_probability_and_monier.sql`
- 2026-12-28 13:27:31 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/292_metadata_remaining_print_imprints_preview.sql`
- 2026-12-28 13:27:31 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/292_metadata_remaining_print_imprints.sql`
- 2026-12-28 13:27:31 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/293_metadata_scribd_print_imprints_preview.sql`
- 2026-12-28 13:27:31 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/293_metadata_scribd_print_imprints.sql`
- 2026-12-28 13:27:32 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/294_metadata_lamboley_courses_preview.sql`
- 2026-12-28 13:27:32 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/294_metadata_lamboley_courses.sql`
- 2026-12-28 13:27:32 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/295_metadata_explicit_edition_years_preview.sql`
- 2026-12-28 13:27:32 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/295_metadata_explicit_edition_years.sql`
- 2026-12-28 13:27:32 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/296_metadata_historical_jury_identifiers_preview.sql`
- 2026-12-28 13:27:33 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/296_metadata_historical_jury_identifiers.sql`
- 2026-12-28 13:27:33 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/297_metadata_historical_jury_print_works_preview.sql`
- 2026-12-28 13:27:33 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/297_metadata_historical_jury_print_works.sql`
- 2026-12-28 13:27:33 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/298_metadata_historical_jury_remaining_identifiers_preview.sql`
- 2026-12-28 13:27:34 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/298_metadata_historical_jury_remaining_identifiers.sql`
- 2026-12-28 13:27:34 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/299_metadata_historical_jury_original_years_preview.sql`
- 2026-12-28 13:27:34 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/299_metadata_historical_jury_original_years.sql`
- 2026-12-28 13:27:34 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/300_metadata_historical_jury_named_volumes_preview.sql`
- 2026-12-28 13:27:35 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/300_metadata_historical_jury_named_volumes.sql`
- 2026-12-28 13:27:35 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/301_metadata_historical_jury_original_series_preview.sql`
- 2026-12-28 13:27:35 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/301_metadata_historical_jury_original_series.sql`
- 2026-12-28 13:27:35 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/302_metadata_historical_jury_french_works_preview.sql`
- 2026-12-28 13:27:35 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/302_metadata_historical_jury_french_works.sql`
- 2026-12-28 13:27:36 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/303_metadata_historical_jury_edition_dates_preview.sql`
- 2026-12-28 13:27:36 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/303_metadata_historical_jury_edition_dates.sql`
- 2026-12-28 13:27:36 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/304_metadata_historical_jury_imprints_preview.sql`
- 2026-12-28 13:27:36 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/304_metadata_historical_jury_imprints.sql`
- 2026-12-28 13:27:37 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/305_metadata_identified_books_articles_preview.sql`
- 2026-12-28 13:27:37 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/305_metadata_identified_books_articles.sql`
- 2026-12-28 13:27:37 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/306_metadata_periodicals_and_credits_preview.sql`
- 2026-12-28 13:27:37 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/306_metadata_periodicals_and_credits.sql`
- 2026-12-28 13:27:37 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/307_metadata_numbered_jury_volumes_preview.sql`
- 2026-12-28 13:27:38 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/307_metadata_numbered_jury_volumes.sql`
- 2026-12-28 13:27:38 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/308_metadata_jury_series_and_credits_preview.sql`
- 2026-12-28 13:27:38 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/308_metadata_jury_series_and_credits.sql`
- 2026-12-28 13:27:38 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/309_metadata_jury_analysis_probability_preview.sql`
- 2026-12-28 13:27:38 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/309_metadata_jury_analysis_probability.sql`
- 2026-12-28 13:27:39 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/310_metadata_jury_print_probability_geometry_preview.sql`
- 2026-12-28 13:27:39 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/310_metadata_jury_print_probability_geometry.sql`
- 2026-12-28 13:27:39 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/311_metadata_jury_classic_series_preview.sql`
- 2026-12-28 13:27:39 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/311_metadata_jury_classic_series.sql`
- 2026-12-28 13:27:39 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/312_metadata_jury_gostiaux_and_print_preview.sql`
- 2026-12-28 13:27:40 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/312_metadata_jury_gostiaux_and_print.sql`
- 2026-12-28 13:27:40 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/313_metadata_jury_henrici_lehning_preview.sql`
- 2026-12-28 13:27:40 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/313_metadata_jury_henrici_lehning.sql`
- 2026-12-28 13:27:40 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/314_metadata_jury_probability_algebra_preview.sql`
- 2026-12-28 13:27:41 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/314_metadata_jury_probability_algebra.sql`
- 2026-12-28 13:27:41 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/315_metadata_jury_monier_polya_preview.sql`
- 2026-12-28 13:27:41 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/315_metadata_jury_monier_polya.sql`
- 2026-12-28 13:27:41 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/316_metadata_jury_ramis_to_schwartz_preview.sql`
- 2026-12-28 13:27:41 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/316_metadata_jury_ramis_to_schwartz.sql`
- 2026-12-28 13:27:42 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/317_metadata_jury_serfati_zavidovique_preview.sql`
- 2026-12-28 13:27:42 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/317_metadata_jury_serfati_zavidovique.sql`
- 2026-12-28 13:27:42 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/318_metadata_remaining_jury_print_preview.sql`
- 2026-12-28 13:27:42 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/318_metadata_remaining_jury_print.sql`
- 2026-12-28 13:27:43 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/319_metadata_jury_roster_corrections_preview.sql`
- 2026-12-28 13:27:43 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/319_metadata_jury_roster_corrections.sql`
- 2026-12-28 13:27:43 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/320_metadata_final_print_candidates_preview.sql`
- 2026-12-28 13:27:43 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/data/320_metadata_final_print_candidates.sql`
- 2026-12-28 13:27:43 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/diagnostics/verify_320_catalogue.sql`
- 2026-12-28 13:27:43 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/10_validate_database.sql`
- 2026-12-28 13:27:43 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/diagnostics/audit_metadata_final_checkpoint.sql`
- 2026-12-28 13:27:44 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/diagnostics/audit_reviewed_metadata.sql`
- 2026-12-28 13:27:44 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d enriched -f sql/diagnostics/reviewed_catalogue_fingerprints.sql`
- 2026-12-28 13:27:45 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/pg_dump -Fc --no-owner --no-acl -d enriched -f /tmp/catalogue320.TEZ4NC4h/agregation-enriched-2310-320.dump`
- 2026-12-28 13:27:45 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/createdb -T template0 restored`
- 2026-12-28 13:27:45 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/pg_restore -1 --no-owner --no-acl -d restored /tmp/catalogue320.TEZ4NC4h/agregation-enriched-2310-320.dump`
- 2026-12-28 13:27:45 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d restored -f sql/diagnostics/verify_320_catalogue.sql`
- 2026-12-28 13:27:45 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d restored -f sql/10_validate_database.sql`
- 2026-12-28 13:27:45 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d restored -f sql/diagnostics/audit_metadata_final_checkpoint.sql`
- 2026-12-28 13:27:45 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d restored -f sql/diagnostics/audit_reviewed_metadata.sql`
- 2026-12-28 13:27:46 UTC — SUCCESS (exit 0) `/workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin/psql -XqAt -v ON_ERROR_STOP=1 -d restored -f sql/diagnostics/reviewed_catalogue_fingerprints.sql`
- 2026-12-28 13:27:46 UTC — SUCCESS (exit 0): 107 migrations, 58 previews, step 320 assertions, protected rows and full restore fingerprints matched. 626b4cb5adfa8d4aa4b0c01b763f49602da67adcf0c7b3f4bc63891490fa2433  agregation-enriched-2310-320.dump

## 2026-12-28 13:28:38 UTC — Export and restore checkpoint 324

- Isolated local test, base a9cf8e3ab87e7a852999ef566735d834ef042d23. Command: `bash scripts/bash/export_metadata_checkpoint_324.sh ../pg/usr/lib/postgresql/17/bin ../export324`. Private reports in /tmp/catalogue324.cyegsd0n.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_324_test.sh /workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin /tmp/catalogue324.cyegsd0n/test --export` uses dump/agregation-enriched-2310-320.dump, SQL steps 321–324, graph tests, validation, audits and fingerprints.
- 2026-12-28 13:28:58 UTC — SUCCESS (exit 0). Restored 2310 books, 22 edges, 53 reachable pairs, depth 5. All 23 fingerprints matched, 22 unchanged from 320. Eleven expected refusals and four undo checks passed. e198b803878417fe62ea8c7fc3b206d59ff8adb8ea4ff663ffb9a9ed88171453  agregation-enriched-2310-324.dump
- Local work e631ecf37d93e315cd74b83f47e2a0aa99c8eb2f, same library prefix as the 320 run. No unexpected errors. Tests in scripts/tests/321–324 checked exact graph rows and order, self-links, cyclic inserts and updates. All eleven expected psql exit codes were 3. Global report 2310|22|8|2288|3082|0 with three stock groups and no anomalies. The restored audit matched 320 for 3,082 imports, 3,211 citations and 564 inventory rows (1,236 copies). The only changed fingerprint against 320 is dependency (22 rows). Copied the three new files to dump/ for release.

## 2026-12-28 13:29:08 UTC — Export and restore checkpoint 324

- Isolated local test, base a9cf8e3ab87e7a852999ef566735d834ef042d23. Command: `bash scripts/bash/export_metadata_checkpoint_324.sh ../pg/usr/lib/postgresql/17/bin ../repeat324`. Private reports in /tmp/catalogue324.pis9NhmD.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_324_test.sh /workspace/scratch/7492f36a74d9/pg/usr/lib/postgresql/17/bin /tmp/catalogue324.pis9NhmD/test --export` uses dump/agregation-enriched-2310-320.dump, SQL steps 321–324, graph tests, validation, audits and fingerprints.
- 2026-12-28 13:29:30 UTC — SUCCESS (exit 0). Restored 2310 books, 22 edges, 53 reachable pairs, depth 5. All 23 fingerprints matched, 22 unchanged from 320. Eleven expected refusals and four undo checks passed. 7230254b5180d30794315777960da8c23db7cb527cbc5c2ee0e40c98f43a0634  agregation-enriched-2310-324.dump

## 2026-12-28 13:30:21 UTC — Verify catalogue documentation and restore commands

- Local test on work e631ecf37d93e315cd74b83f47e2a0aa99c8eb2f. Command: `python3 scripts/review/check_readme_guide_links.py`. SUCCESS (exit 0). README.md: all local links resolve docs/catalogue_guide.md: all local links resolve logs/README.md: all local links resolve docs/321_analysis_topology.md: all local links resolve docs/322_algebra.md: all local links resolve docs/323_probability.md: all local links resolve docs/324_numerical_optimization.md: all local links resolve 139 local links, four replay anchors and both restore procedures verified.

## 2026-12-28 13:30:21 UTC — Verify archived SHA-256 files and independently rebuilt fingerprints

- Local test on work e631ecf37d93e315cd74b83f47e2a0aa99c8eb2f. Command: `(cd dump && sha256sum -c *.dump.sha256) && cmp dump/agregation-enriched-2310-324.fingerprints.txt ../repeat324/agregation-enriched-2310-324.fingerprints.txt`. SUCCESS (exit 0). agregation-enriched-2310-320.dump: OK agregation-enriched-2310-324.dump: OK agregation-reviewed-2310.dump: OK
