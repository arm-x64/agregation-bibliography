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
