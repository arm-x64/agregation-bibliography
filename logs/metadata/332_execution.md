# Checkpoint 332 — combined integration

- 2027-01-01 14:29:47 UTC — `bash scripts/bash/restore_332_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test332-combined` started, base f8c8871cbc4b418975d2c00cc9d8238b3d460608.
- Success: 347 classifications, 8 edges (46 total), 104 reachable, depth 6; 20 protected fingerprints, no changes to unreviewed fields, exact undo and replay, independent restore and undo to 331, all 23 fingerprints matched. SHA-256: 7cc06249321b2221b8262a110b0ed36bd8af46d997a010bb747e54e7698ef8a4  agregation-enriched-2320-332.dump.
- 2027-01-01 14:30:14 UTC — integration exit 0. Reports retained in isolated scratch.
- Preliminary integrated archive above was a successful candidate, not the release. Subject review refined two labels before the final test; regenerate the combined archive.
- 2027-01-01 14:30:57 UTC — `bash scripts/bash/restore_332_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test332-final` started, base f8c8871cbc4b418975d2c00cc9d8238b3d460608.
- Success: 347 classifications, 8 edges (46 total), 104 reachable, depth 6; 20 protected fingerprints, no changes to unreviewed fields, exact undo and replay, independent restore and undo to 331, all 23 fingerprints matched. SHA-256: 1a56afb2e45c6ec1592288607c9d24133183d9cfd2a2d292e0064b9216f5313f  agregation-enriched-2320-332.dump.
- 2027-01-01 14:31:19 UTC — integration exit 0. Reports retained in isolated scratch.
- 2027-01-01 14:31:40 UTC — `python3 -B scripts/tests/catalogue_manifest_test.py`: SUCCESS; historical pins, idempotence, synthetic release, SHA/counts and downgrade guards.
- 2027-01-01 14:31:40 UTC — `python3 -B scripts/review/catalogue_manifest.py`: SUCCESS; generated candidate manifest from local committed archive.
- 2027-01-01T14:32:17Z — local 332 idempotence and historical 331 manifest comparison passed. Transferred the actual archive and all reviewed files through GitHub: binary blob and complete tree IDs identical to the tested local source. Source commit 941551505239552c64109b525d2f25d7ed5d46d8; manifest records its UTC commit time.
