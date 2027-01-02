
- 2027-01-02T09:00:52Z: `python3 -B scripts/review/inspect_408_sources.py 1074 1300 1215 1528` isolated catalogue source inspection exit 0.

- 2027-01-02T09:00:57Z: `python3 -B scripts/review/check_408_known_isbn.py` public Sudoc MARC query exit 0.

- 2027-01-02T09:02:26Z: `python3 -B scripts/review/check_date_edition_408_queue_root.py ../catalogue407-root.json` immutable verified baseline queue reconciliation exit 0.

- 2027-01-02T09:02:26Z: `python3 -B scripts/review/update_408_documentation.py` documentation generation exit 0.
2027-01-02T09:00:47Z screen_408_new.py success.

2027-01-02T09:01:49Z inspect_408_sources.py 2020 2021 2022 2778 2574 2182 2293 success; prepare_408.py success.

2027-01-02T09:02:17Z generator/check/sql success; see 408_generation.txt 408_queue_check.txt.

2027-01-02T09:02:37Z external metadata queries documented in decisions and reviewed TSV.

2027-01-02T09:02:50Z restore_408_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg408-metadata-review-final exit0. All standalone validations passed.
- 2027-01-02 09:02:53 UTC — `bash scripts/bash/restore_408_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test408-root` started, base 3f4d1f9aa8873c96a5b3075dfc67c4a2fcd3ec79.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 407, all 23 baseline fingerprints matched. SHA-256: b8d4761c3d32610347fbed9270523df6009ad6e2becd9553bd987929189f0873  agregation-enriched-2320-408.dump.
- 2027-01-02 09:03:13 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 09:04:03 UTC: `python3 -B scripts/tests/catalogue_manifest_test.py` and `python3 -B scripts/review/catalogue_manifest.py` exit0; source d99629df3dc71580dca0037d1ed7b3069657268a, manifest 2877297ab507dfe86f91ef0a0187eda676297abe, [manifest CI](https://github.com/arm-x64/agregation-bibliography/actions/runs/53275886645) successful, published manifest byte-identical to local regeneration, work historical ref unchanged.
- 09:06:02 UTC: [sync #94](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53275995658) success; `python3 -B scripts/review/verify_408_live.py ../catalogue407-root.json https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` verified staging. 09:07:52 UTC: [promotion #76](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53276186199) success; same verification script with `https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` exit0, identical SHA catalogue 7fa3b1bf1fa990c83605357d686bcdeb5f64f0932243bcb3b8752642478db5b9 and graph 13210ad498b7937934e38e58a5125e60790d7b06482361321966681f3485650b across all three. 2320 books, 3221 sources, 107 edges, 267 reachable, depth6; 1255 years, 512 edition labels, 796 ISBNs, 64 unclassified. No D1 writes or stock changes. IE synced 473aea9ea0cc3cb1a6ccc7b80e177f02a61f5227.
