# 2026-12-31 09:24:27 UTC — Export and restore checkpoint 327

- Isolated PostgreSQL test, base 584d3d39ac99fa14cd872526fd7c3db2b7a39dab. Command: `bash scripts/bash/export_metadata_checkpoint_327.sh /workspace/scratch/ce134fb6cb57/pg/usr/lib/postgresql/17/bin ../export327`. Private reports in /tmp/catalogue327.VjjpwDuj.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_327_test.sh /workspace/scratch/ce134fb6cb57/pg/usr/lib/postgresql/17/bin /tmp/catalogue327.VjjpwDuj/test --export` uses dump 326, SQL 327, validation, audits, graph tests, fingerprints and undo on a separate restore.
- 2026-12-31 09:24:33 UTC — SUCCESS (exit 0). Restored 2316 books, 3217 citations, 32 edges, 80 pairs, depth 6. All 23 fingerprints matched, 22 unchanged from 326. Undo verified. 393cae7a899afbf0284b33d6101c4f3218ba90f1df910df2f9cbdc0c88e479c5  agregation-enriched-2316-327.dump
