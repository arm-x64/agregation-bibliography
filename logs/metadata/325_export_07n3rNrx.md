# 2026-12-30 13:01:55 UTC — Export and restore checkpoint 325

- Isolated PostgreSQL test, base f56fb6fe8188a51cc9ff9bed09769e7503484c82. Command: `bash scripts/bash/export_metadata_checkpoint_325.sh ../pg17/usr/lib/postgresql/17/bin ../export325`. Private reports in /tmp/catalogue325.07n3rNrx.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_325_test.sh /workspace/scratch/ee33aeb4cbd4/pg17/usr/lib/postgresql/17/bin /tmp/catalogue325.07n3rNrx/test --export` uses dump/agregation-enriched-2310-324.dump, SQL step 325, graph tests, validation, audits and fingerprints.
- 2026-12-30 13:02:17 UTC — SUCCESS (exit 0). Restored 2310 books, 24 edges, 68 reachable pairs, depth 6. All 23 fingerprints matched, 22 unchanged from 324. Nine expected refusals and undo checks passed. adc5c09465ecab4c617cb11890d9d071bdc6c8ea2a0f066ac244d8cea323a6e0  agregation-enriched-2310-325.dump
