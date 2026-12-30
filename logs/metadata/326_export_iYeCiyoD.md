# 2026-12-30 20:07:49 UTC — Export and restore checkpoint 326

- Isolated PostgreSQL test, base 6e438378f5502749dcf5919f52a32b75b6d470db. Command: `bash scripts/bash/export_metadata_checkpoint_326.sh ../pg17/usr/lib/postgresql/17/bin ../export326`. Private reports in /tmp/catalogue326.iYeCiyoD.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_326_test.sh /workspace/scratch/ee33aeb4cbd4/pg17/usr/lib/postgresql/17/bin /tmp/catalogue326.iYeCiyoD/test --export` uses the 325 archive, SQL 326, graph tests, validation, audits and fingerprints.
- 2026-12-30 20:08:15 UTC — SUCCESS (exit 0). Restored 2316 books, 3217 sources, 24 edges, 68 pairs, depth 6. All 23 fingerprints matched. Eight expected refusals and undo passed. e500b00e36a3e54da12f28633e69818e3f42abf76848d8e45167ae01e4e47142  agregation-enriched-2316-326.dump
