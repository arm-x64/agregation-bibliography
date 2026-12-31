# 2026-12-31 07:09:42 UTC — Export and restore checkpoint 329

- Isolated PostgreSQL test, base 3858513b6d9cd3e9ec4513c4bef186cb59fa968c. Command: `bash scripts/bash/export_metadata_checkpoint_329.sh ../pg/usr/lib/postgresql/17/bin ../export329`. Private reports in /tmp/catalogue329.pzXLNj1N.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_329_test.sh /workspace/scratch/ce134fb6cb57/pg/usr/lib/postgresql/17/bin /tmp/catalogue329.pzXLNj1N/test --export` uses the 326 archive, SQL 327, 328 and 329, graph tests, validation, audits and fingerprints.
- 2026-12-31 07:10:05 UTC — SUCCESS (exit 0). Restored 2320 books, 3221 sources, 32 edges, 80 pairs, depth 6. All 23 fingerprints matched. Nine expected refusals and undo passed. 33b40560a49f36cca99dc9dd3a582d292ae47a7bcf34bbaaf91d591a8d31d068  agregation-enriched-2320-329.dump
