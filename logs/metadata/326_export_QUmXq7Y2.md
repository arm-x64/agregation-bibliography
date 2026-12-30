# 2026-12-30 20:09:23 UTC — Export and restore checkpoint 326

- Isolated PostgreSQL test, base 4b3b9562060899ef556a54374da8ce260e582147. Command: `bash scripts/bash/export_metadata_checkpoint_326.sh ../pg17/usr/lib/postgresql/17/bin ../roundtrip326`. Private reports in /tmp/catalogue326.QUmXq7Y2.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_326_test.sh /workspace/scratch/ee33aeb4cbd4/pg17/usr/lib/postgresql/17/bin /tmp/catalogue326.QUmXq7Y2/test --export` uses the 325 archive, SQL 326, graph tests, validation, audits and fingerprints.
- Verified existing release in published326. SHA-256 and 23 fingerprints OK. e500b00e36a3e54da12f28633e69818e3f42abf76848d8e45167ae01e4e47142  agregation-enriched-2316-326.dump
- 2026-12-30 20:09:51 UTC — SUCCESS (exit 0). Restored 2316 books, 3217 sources, 24 edges, 68 pairs, depth 6. All 23 fingerprints matched. Eight expected refusals and undo passed. 087b02770dabff5f60e2837692b17e8e62b9eb60c1bf9676963088d23a0eb715  agregation-enriched-2316-326.dump

- Local 4b3b956 mirrors GitHub archive commit `ee3e6fe35ee52602d3a379dc3dc305c87bdd209f`. The distributed archive is e500b00e…47142. The fresh test rebuild is private. Both restores matched their complete fingerprints. `scripts/tests/326_replay_imports.sql` compared all rows excluding only the new batch and six row timestamps. No unexpected warnings or errors.
- 2026-12-30 20:09:58 UTC — SUCCESS (exit 0). Local test `python3 -B scripts/review/catalogue_manifest.py --stdout` selected checkpoint 326, 2316 books, verified the archive SHA-256 and both book counts from the fingerprints. Local Git returned 4b3b956 and its date. The published file uses the GitHub commit and date of the same tree. No warnings.
