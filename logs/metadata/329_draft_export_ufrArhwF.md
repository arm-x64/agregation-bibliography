# 2026-12-31 07:05:51 UTC — Export and restore checkpoint 328

- Isolated PostgreSQL test, base b6a288efc998b5ca259d1c8be4e6b64d85ebe771. Command: `bash scripts/bash/export_metadata_checkpoint_328.sh ../pg/usr/lib/postgresql/17/bin ../replay328`. Private reports in /tmp/catalogue328.ufrArhwF.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_328_test.sh /workspace/scratch/ce134fb6cb57/pg/usr/lib/postgresql/17/bin /tmp/catalogue328.ufrArhwF/test --export` uses the 326 archive, SQL 327 and 328, graph tests, validation, audits and fingerprints.
- Verified existing release in published328. SHA-256 and 23 fingerprints OK. ddde4824e67dafd79e6572bcc5a08402ae4a03a2384e12507ec63229bd40cca3  agregation-enriched-2320-328.dump
- 2026-12-31 07:06:15 UTC — SUCCESS (exit 0). Restored 2320 books, 3221 sources, 32 edges, 80 pairs, depth 6. All 23 fingerprints matched. Nine expected refusals and undo passed. ecd8cb227d0a073f712d42251f4b1b25dcfacd1eae37cf93b964699ff80e6dfe  agregation-enriched-2320-328.dump
