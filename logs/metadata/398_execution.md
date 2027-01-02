- 2027-01-02 07:12:54 UTC — Revue manuelle de preuves nouvelles (2899, 1583, 2710, 2723) et réserves, docs/398_new_discriminators.md. Données de publication du jury et du volume original concordantes. Aucun accès aux exemplaires ni réattribution d’identifiant.
- 2027-01-02 07:13:00 UTC — Queue reconciliation `python3 -B scripts/review/check_date_edition_398_queue.py ../catalogue397-root.json`, `python3 -B scripts/review/check_isbn_398_queue.py ../catalogue397-root.json`, and documentation generator `python3 -B scripts/review/update_398_documentation.py`, exit 0.
- 2027-01-02 07:13:49 UTC — Reconciliation and documentation regenerated from final fixed decisions (213 excluded; archived source title mismatch). Both checks and documentation generator exit 0. Provisional blob objects unused; old tracked files untouched.
- 2027-01-02 07:13:52 UTC — `bash scripts/bash/restore_398_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test398-root` started, base fc92da466119f5ea59941c03498083dceb838619.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 397, all 23 baseline fingerprints matched. SHA-256: 3d99c724fdd3e7e841f8225deb02bb42655ebd0e32202fff7d852a604865c253  agregation-enriched-2320-398.dump.
- 2027-01-02 07:14:11 UTC — publication validation exit 0. Reports retained in isolated scratch.

2027-01-02T07:11:05Z inspect candidate fields; python scripts/review/inspect_398_candidates.py 119 213 230 243 246 398 441 2184 360 301 302 231 218 283 1860 226 1062 366 242 337 1390 exit0. Baseline fc92da4.

2027-01-02T07:11:34Z prepare_398_builders.py exit 0.

2027-01-02T07:12:30Z adapt_398_isbn_guard.py exit 0.

2027-01-02T07:12:35Z build_metadata_398.py ../catalogue397-root.json exit 0.

2027-01-02T07:12:36Z build_398_sql_tests.py exit 0.

2027-01-02T07:12:39Z check_date_edition_398_queue.py exit 0.

2027-01-02T07:13:09Z inspect_398_sources.py exit 0. Read-only original CSV citations, output 398_original_citations.txt.

2027-01-02T07:13:10Z scripts/bash/restore_398_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg398-metadata-review-final exit 0 (log 398_pg17_tests.txt).

2027-01-02T07:13:25Z QA original citation mismatch 213. Initial PG test succeeded for provisional 14 rows, but raw source indicates other title; removed 213 before release and regenerate frozen 13-row lot. Initial test log retained.

2027-01-02T07:13:26Z build_metadata_398.py final exit 0.

2027-01-02T07:13:26Z build_398_sql_tests.py final exit 0.

2027-01-02T07:13:26Z check_date_edition_398_queue.py final exit 0.

2027-01-02T07:13:40Z check_isbn_398_queue.py exit 1.

2027-01-02T07:13:46Z check_isbn_398_queue.py retry exit 0. Prior assertion corrected to 1717 ledger keys (1525 pending plus 192 previous adds).

2027-01-02T07:13:46Z scripts/bash/restore_398_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg398-metadata-review-final-v2 exit 0 (log 398_pg17_tests.txt).
- 2027-01-02 07:14:28 UTC — The independent root checker scripts executed above are preserved exactly with suffix _root.py; the reviewer checkers retained under their original names.
- 2027-01-02 07:15 UTC — source eddf0868778b9c54673a167a486435591dbe217a; manifest 2c5a141566c53319bb15c47e86a98dc63664574b; CI [run](https://github.com/arm-x64/agregation-bibliography/actions/runs/53264917897) succeeded; local regenerated manifest byte identical. Historical work pin unchanged.
- 07:18 UTC — Synchronisation [run](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53265013965) and promotion [run](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53265164937) succeeded; Explorer commit 7e5521a2e508e51fb55665764349985f6fcb1d70. Independent `python3 -B scripts/review/verify_398_live.py ../catalogue397-root.json https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` exit 0 on all three endpoints, catalogue SHA-256 b53c75aec390134180b84962b80a5fb5bba22b67fa9ab0c3ec96598140a36f98, graph e855c3e71b21bde2fbcf5f37294bf65499c7694a61a0f19174c94004143f61e4. Exact 1229 years/455 editions/796 ISBN, unchanged 107 dependencies; no account or D1 changes.
