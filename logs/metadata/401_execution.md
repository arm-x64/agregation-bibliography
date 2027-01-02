# Checkpoint 401 execution journal

- 2027-01-02T07:50:44Z — python3 -B scripts/review/screen_401_translation_qualifiers.py > logs/metadata/401_translation_qualifiers.txt, exit 0; existing lower-ID ISBN authority evidence screened for explicit edition/translation qualifiers.
- 2027-01-02T07:52:02Z — authority review confirmed distinct qualifiers 877 2e edition remaniée and1565 translation of first English edition, both exact original citations and existing ISBN. Holds 1381/1455/1617/2425 documented; trimmed trailing formatting only in generated report.
- 2027-01-02T07:52:08Z — python3 -B scripts/review/screen_401_early_qualifiers.py > logs/metadata/401_early_qualifiers.txt exit0. Prior 387–389 authority records rescanned for overlooked edition qualifiers.
- 2027-01-02T07:52:31Z — prior authority screen further verified 369 BnF exact revision qualifier; held for future checkpoint 402 because 401 frozen. 713 3e edition belongs to erroneous shared ISBN of Lecaillon, excluded. Trailing whitespace formatting only removed from generated screen output.
- 2027-01-02T07:52:31Z — python3 -B scripts/review/check_date_edition_401_queue_root.py ../catalogue400-root.json and python3 -B scripts/review/update_401_documentation.py, exit 0. Frozen 7 notices, 1 year and 6 edition labels, zero ISBN; date queue 3288 keys, prior ISBN queue398 preserved.
- 2027-01-02 07:52:34 UTC — `bash scripts/bash/restore_401_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test401-root` started, base 34ce94bcf7238ae4ee30fceeebf1218c07064600.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 400, all 23 baseline fingerprints matched. SHA-256: 51671b16a09d99773754dee66d6ace67ee111b9b940aafeb4388263038a136da  agregation-enriched-2320-401.dump.
- 2027-01-02 07:52:58 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02T07:50:36Z: python scripts/review/screen_401_remaining.py — SUCCESS.

- 2027-01-02T07:51:13Z: python scripts/review/inspect_401_sources.py 405 292 549 1169 2332 1365 979 1283 — SUCCESS.

- 2027-01-02T07:51:50Z: python scripts/review/inspect_401_sources.py 877 1565 — SUCCESS.

- 2027-01-02T07:52:14Z: python scripts/review/build_metadata_401.py ../catalogue400-root.json — generation journal 401_generation.txt.

- 2027-01-02T07:52:14Z: python scripts/review/check_date_edition_401_queue.py ../catalogue400-root.json — ledger check 401_queue_check.txt.

- 2027-01-02T07:52:14Z: python scripts/review/build_401_sql_tests.py — generated guards/tests.

- 2027-01-02T07:52:44Z: bash scripts/bash/restore_401_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg401-metadata-review-final — exit 0.

- 2027-01-02 07:54 UTC — source c347d2f547bce2aee0fcb980609abbd831243c84; manifest dfa508f3623eee9db1e86978b12c336e0907e855. CI [run](https://github.com/arm-x64/agregation-bibliography/actions/runs/53268779688) succeeded. Local python3 -B scripts/tests/catalogue_manifest_test.py initially failed (nested alternate object stores too deep in isolated test clone; unable to read historical tree, exit 1), fixture retained. bash scripts/bash/401_repack_shared_checkout.sh exit 0 (copies reachable history, no deletion). Repeated python3 -B scripts/tests/catalogue_manifest_test.py succeeded with remaining nesting warnings; python3 -B scripts/review/catalogue_manifest.py succeeded, regenerated manifest byte identical, historical work unchanged. Next checkpoint should start with independent clone of remote main instead of another deeply nested shared checkout.
- 07:55 UTC — [Synchronisation](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53268877709) succeeded; staging independently verified against checkpoint 400. [Promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53269015734) succeeded; Explorer commit 24bf0a7250cd1fde53ef03bfa375104f8c82ad00. 07:57 UTC: python3 -B scripts/review/verify_401_live.py ../catalogue400-root.json https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev exit 0; identical catalogue SHA-256 05f2e301295531b8eabc432df5259ede443ace56f13380d3a7a9ac1a984295d7, graph a681767d97008e6b83d8509771d4ed5bd01fba1f789938b20d5f9219b72b6940. Exact 1239 years, 470 edition labels and 796 ISBN; 2320 books, 3221 sources, 107 edges, 267 paths depth6, 64 held subjects. No account or D1 changes.
