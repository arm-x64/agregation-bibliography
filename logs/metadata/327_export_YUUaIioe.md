# 2026-12-31 09:26:35 UTC — Export and restore checkpoint 327

- Isolated PostgreSQL test, base 672196ddc7c3d0009d07369c8ca84b8c54d7ddb6. Command: `bash scripts/bash/export_metadata_checkpoint_327.sh /workspace/scratch/ce134fb6cb57/pg/usr/lib/postgresql/17/bin ../replay327`. Private reports in /tmp/catalogue327.YUUaIioe.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_327_test.sh /workspace/scratch/ce134fb6cb57/pg/usr/lib/postgresql/17/bin /tmp/catalogue327.YUUaIioe/test --export` uses dump 326, SQL 327, validation, audits, graph tests, fingerprints and undo on a separate restore.
- Verified published327 against the clean replay. 393cae7a899afbf0284b33d6101c4f3218ba90f1df910df2f9cbdc0c88e479c5  agregation-enriched-2316-327.dump
- 2026-12-31 09:26:49 UTC — SUCCESS (exit 0). Restored 2316 books, 3217 citations, 32 edges, 80 pairs, depth 6. All 23 fingerprints matched, 22 unchanged from 326. Undo verified. bb8006f3535565ca11fdfedf3046b847835c31a626fda43e7d4b38524243b128  agregation-enriched-2316-327.dump
