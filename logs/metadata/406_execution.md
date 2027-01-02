
- 2027-01-02T08:41:42Z: python3 -B scripts/review/check_406_known_isbn.py exit 0. Exact ISBN source fields in 406_known_isbn_authority.txt.

- 2027-01-02T08:41:56Z: python3 -B scripts/review/inspect_406_sources.py 761 843 3015 2427 exit 0.

- 2027-01-02T08:42:31Z: python3 -B scripts/review/check_date_edition_406_queue_root.py ../catalogue405-root.json exit 0.

- 2027-01-02T08:42:31Z: python3 -B scripts/review/update_406_documentation.py exit 0.

- 2027-01-02T08:43:12Z: saved pre-correction frozen 406 decisions, CSV and exact executed SQL guard in scripts/tmp/406_initial; full initial queue retained in isolated scratch. Corrected reason of Lax 761 from paperback to hardback based on exact Sudoc; no target values changed. New canonical and queue verification follow.

- 2027-01-02T08:43:12Z: reran python3 -B scripts/review/check_date_edition_406_queue_root.py ../catalogue405-root.json exit 0.
2027-01-02T08:40:59Z screen_406_new.py success.

2027-01-02T08:41:53Z inspect_406_sources.py 427 481 1139 1199 555 761 843 3015 2427 1820 2178 success; prepare_406.py success.

2027-01-02T08:42:18Z generator/check/sql success; see 406_generation.txt 406_queue_check.txt.

2027-01-02T08:42:38Z external metadata queries documented in decisions and reviewed TSV; original jury raw semicolon rows23 and90 inspected separately.

2027-01-02T08:42:47Z original test success; provenance correction hardcover only; regenerated payload and controlling hashes; prior initial logs retained.

2027-01-02T08:43:14Z restore_406_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg406-metadata-review-corrected exit0, final corrected CSV and complete test success.
- 2027-01-02 08:43:35 UTC — `bash scripts/bash/restore_406_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test406-root` started, base d861e8d38a09f4dfa09c4c498db3d38d3d78418a.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 405, all 23 baseline fingerprints matched. SHA-256: 6a73f1143a5cbd0b5bac0cde9886ac92892321e5a9d331ffdf2d40ba8230816e  agregation-enriched-2320-406.dump.
- 2027-01-02 08:43:53 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02 08:45 UTC — source 71779e3f8db26e2b1b122aadcd79202ff206000c; manifest fc21f85e70a2c7694a81761aaf83032870a411ba. CI [run](https://github.com/arm-x64/agregation-bibliography/actions/runs/53273944781) succeeded; python3 -B scripts/tests/catalogue_manifest_test.py and python3 -B scripts/review/catalogue_manifest.py succeeded, regenerated manifest byte identical, historical work unchanged.
- 08:46 UTC — [Synchronisation](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53274043222) succeeded, but two independent staging verification attempts returned exit 1 because /api/publication still reported deployedCheckpoint 405 while the manifest was 406. No retry deployment; waited for propagation, observed exact 406 catalogue asset 08:47:04 UTC, then python3 -B scripts/review/verify_406_live.py ../catalogue405-root.json https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev exit 0 at 08:47:16.
- 08:49 UTC — [Promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53274262048) succeeded; Explorer commit 55123c750bfb741f3e3d372d2198a0c73540a7f9. python3 -B scripts/review/verify_406_live.py ../catalogue405-root.json https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev exit 0; identical catalogue SHA-256 98a55368f442c045d04d5bb44f28d61ed9d7da7523436fc47255d996e912d058, graph a552262746ec233e25972deb902760245e695c8ba72ea4a86b73e8974789a9a1. Exact 1247 years, 503 edition labels and 796 ISBN; 2320 books, 3221 sources, 107 edges, 267 paths depth6, 64 held subjects. No account or D1 changes.
