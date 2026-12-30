# 2026-12-30 13:03:03 UTC — Export and restore checkpoint 325

- Isolated PostgreSQL test, base f56fb6fe8188a51cc9ff9bed09769e7503484c82. Command: `bash scripts/bash/export_metadata_checkpoint_325.sh ../pg17/usr/lib/postgresql/17/bin ../export325-roundtrip`. Private reports in /tmp/catalogue325.ZSuurROy.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_325_test.sh /workspace/scratch/ee33aeb4cbd4/pg17/usr/lib/postgresql/17/bin /tmp/catalogue325.ZSuurROy/test --export` uses dump/agregation-enriched-2310-324.dump, SQL step 325, graph tests, validation, audits and fingerprints.
- Published archive restored in published325. Graph, audits and all 23 fingerprints matched. Verified SHA-256: adc5c09465ecab4c617cb11890d9d071bdc6c8ea2a0f066ac244d8cea323a6e0  agregation-enriched-2310-325.dump
- 2026-12-30 13:03:28 UTC — SUCCESS (exit 0). Restored 2310 books, 24 edges, 68 reachable pairs, depth 6. All 23 fingerprints matched, 22 unchanged from 324. Nine expected refusals and undo checks passed. b280981daa4aa5502cfd140176f767472c19a9d14502f70892a2514090c6497d  agregation-enriched-2310-325.dump
