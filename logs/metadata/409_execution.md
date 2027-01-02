
- 2027-01-02T09:11:17Z: `python3 -B scripts/review/inspect_409_sources.py 1078 1077 1075 452 209 932 484 557` isolated catalogue source inspection exit 0.

- 2027-01-02T09:11:30Z: `python3 -B scripts/review/check_409_known_isbn.py` public Sudoc MARC query exit 0.

- 2027-01-02T09:12:35Z: `python3 -B scripts/review/check_date_edition_409_queue_root.py ../catalogue408-root.json` immutable verified baseline queue reconciliation exit 0.

- 2027-01-02T09:12:35Z: `python3 -B scripts/review/update_409_documentation.py` documentation generation exit 0.
2027-01-02T09:10:50Z exact final local object checkout success (initial fetch before root updated local clone failed); screen_409_new.py success.

2027-01-02T09:11:53Z inspect_409_sources.py 1272 1902 2725 1406 1313 and 2280 success; pdftotext -layout original Lyon PDF and grep exact line217 confirmed; prepare_409.py success.

2027-01-02T09:12:20Z generator/check/sql success; see 409_generation.txt 409_queue_check.txt.

2027-01-02T09:12:39Z external metadata queries documented in decisions and reviewed TSV.

2027-01-02T09:12:49Z restore_409_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg409-metadata-review-final exit0. All standalone validations passed.
- 2027-01-02 09:13:00 UTC — `bash scripts/bash/restore_409_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test409-root` started, base c0297ed27deb8e6fdc61e284078ce390cc4faad2.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 408, all 23 baseline fingerprints matched. SHA-256: 4ffede0bc368ebaa46527fd32feb70b513830e51f80bf8a87be9c5a9a74ee2b1  agregation-enriched-2320-409.dump.
- 2027-01-02 09:13:17 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 09:14:11 UTC: `python3 -B scripts/tests/catalogue_manifest_test.py` and `python3 -B scripts/review/catalogue_manifest.py` exit0; source 7790e8486e577a44de2786f50a120c12d45811b5, manifest 1f55829a9936c7ec614f9c10cf507ebd279efa91, [manifest CI](https://github.com/arm-x64/agregation-bibliography/actions/runs/53276963263) successful, published manifest byte-identical to local regeneration, work historical ref unchanged.
- 09:16:07 UTC: [sync #96](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53277059230) success; `python3 -B scripts/review/verify_409_live.py ../catalogue408-root.json https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` verified staging. 09:17:46 UTC: [promotion #77](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53277242000) success; same verification script with `https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` exit0, identical SHA catalogue b5b8a06b26ba84d14de226152a4a4326de5bae7e57b9b11a52d7a580b52d5e73 and graph 4b6bf5a52393fc054deb418ddec12d2e544e2ec4e3eae219cdf8408d7225f8fd across all three. 2320 books, 3221 sources, 107 edges, 267 reachable, depth6; 1257 years, 518 edition labels, 796 ISBNs, 64 unclassified. No D1 writes or stock changes. IE synced 66cbd30086f25e314882c749f94d3acee55ac054.
