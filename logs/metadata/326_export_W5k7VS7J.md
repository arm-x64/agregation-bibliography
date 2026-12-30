# 2026-12-30 20:08:20 UTC — Export and restore checkpoint 326

- Isolated PostgreSQL test, base 6e438378f5502749dcf5919f52a32b75b6d470db. Command: `bash scripts/bash/export_metadata_checkpoint_326.sh ../pg17/usr/lib/postgresql/17/bin ../replay326`. Private reports in /tmp/catalogue326.W5k7VS7J.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_326_test.sh /workspace/scratch/ee33aeb4cbd4/pg17/usr/lib/postgresql/17/bin /tmp/catalogue326.W5k7VS7J/test --export` uses the 325 archive, SQL 326, graph tests, validation, audits and fingerprints.
- 2026-12-30 20:08:36 UTC — FAILURE (exit 1) during restore, migration, export, round trip and undo. No release. Inspect private logs in /tmp/catalogue326.W5k7VS7J.

- 2026-12-30 20:08:36 UTC. Fresh archive and its own 23 fingerprints passed. The second restore of the earlier archive passed source and graph checks, then stopped at line 2 of audit_metadata_final_checkpoint.sql output. The new import has a different created_at on independent runs. Compare each archive to all its own fingerprints and independently compare imports excluding only the new timestamps. The local base 6e43837 mirrors GitHub work ac9c42b75c7c30edbc5721695d8486609df1a1c7.
