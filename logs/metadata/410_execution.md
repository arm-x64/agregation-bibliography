
- 2027-01-02T09:20:24Z: `python3 -B scripts/review/inspect_410_sources.py 789 1381 2983 2909 950 951 1617 696` isolated catalogue source inspection exit 0.

- 2027-01-02T09:20:31Z: `python3 -B scripts/review/check_410_known_isbn.py` public Sudoc MARC query exit 0.

- 2027-01-02T09:21:54Z: `python3 -B scripts/review/check_date_edition_410_queue_root.py ../catalogue409-root.json` immutable verified baseline queue reconciliation exit 0.

- 2027-01-02T09:21:54Z: `python3 -B scripts/review/update_410_documentation.py` documentation generation exit 0.
2027-01-02T09:20:11Z screen_410_new.py success.

2027-01-02T09:21:04Z inspect_410_sources.py 753 2767 2768 2858 2909 830 2837 2672 2673 success; prepare_410.py success.

2027-01-02T09:21:34Z generator/check/sql success; see 410_generation.txt 410_queue_check.txt.

2027-01-02T09:21:40Z root last candidate1720 incorporated before test, provisional output preserved. Final generator/check/sql success.

2027-01-02T09:22:04Z external metadata queries documented in decisions and reviewed TSV.

2027-01-02T09:22:15Z restore_410_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg410-metadata-review-final exit0. All standalone validations passed.
- 2027-01-02 09:22:24 UTC — `bash scripts/bash/restore_410_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test410-root` started, base 2dde244cc14e65ac78716ea59f51ea0c50f36bcf.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 409, all 23 baseline fingerprints matched. SHA-256: cf4ca023ab3e6ffb2a5a6a86c1edb77d3b97a2d44115fc3f46a1ef267c8a86f8  agregation-enriched-2320-410.dump.
- 2027-01-02 09:22:42 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 09:23:32 UTC: `python3 -B scripts/tests/catalogue_manifest_test.py` and `python3 -B scripts/review/catalogue_manifest.py` exit0; source a3aee11646b3b53466c09a3e0310a8872c0da6c1, manifest 1edb9311717de74151cd3158a209400cfe47ead6, [manifest CI](https://github.com/arm-x64/agregation-bibliography/actions/runs/53277955051) successful, published manifest byte-identical to local regeneration, work historical ref unchanged.
- 09:26:15 UTC: [sync #97](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53278090458) success; `python3 -B scripts/review/verify_410_live.py ../catalogue409-root.json https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` verified staging. 09:28:06 UTC: [promotion #78](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53278310073) success; same verification script with `https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` exit0, identical SHA catalogue 2ca0ea4d5767f745b67075ce10f9855ed35fec9f1fa46fa6b5859c0ea0ca4194 and graph 3afcd99a1c13ac014f06129d30735ad2d7ee7efa2f19f540fb39a6703b25439e across all three. 2320 books, 3221 sources, 107 edges, 267 reachable, depth6; 1257 years, 527 edition labels, 796 ISBNs, 64 unclassified. No D1 writes or stock changes. IE synced 95c7ed5ab2a9c625a9f15bd54bd784afc4ab9a4e.
