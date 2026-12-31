# 2026-12-31 14:37:02 UTC — Export and restore checkpoint 330

- Isolated PostgreSQL test, base 46b78e99274d95cd12a143b9efffcff6faa8f1a3. Command: `bash scripts/bash/export_metadata_checkpoint_330.sh ../pg17/lib/postgresql/17/bin ../export330-replay`. Private reports in /tmp/catalogue330.UJNKS6fT.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_330_test.sh /workspace/scratch/e8b995149664/pg17/lib/postgresql/17/bin /tmp/catalogue330.UJNKS6fT/test --export` uses SQL 330, graph tests, audit, validation, CSV checks and fingerprints.
- Verified existing release in published330. SHA-256 and 23 fingerprints OK. 6ead5a84642c6524e72957e24a996c7eabec27b94d66fe09939f310f7ea3e4cc  agregation-enriched-2320-330.dump
- 2026-12-31 14:37:13 UTC — SUCCESS (exit 0). Restored 2320 books, 3221 sources, 38 edges (19 + 19), 90 pairs, depth 6, no cycles. All 23 fingerprints matched, including after undo to 329. 8a44b675612f22c105d99aaacc2d1c84fe5554cdecc03846f053b64f4e26548c  agregation-enriched-2320-330.dump
