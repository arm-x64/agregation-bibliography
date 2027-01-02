
- 2027-01-02T08:51:01Z: python3 -B scripts/review/check_407_known_isbn.py exit 0. Exact ISBN source fields.

- 2027-01-02T08:51:33Z: python3 -B scripts/review/check_407_more_isbn.py exit 0.

- 2027-01-02T08:52:06Z: python3 -B scripts/review/inspect_407_sources.py 733 754 559 563 842 939 640 exit 0.

- 2027-01-02T08:52:17Z: python3 -B scripts/review/check_date_edition_407_queue_root.py ../catalogue406-root.json exit 0.

- 2027-01-02T08:52:17Z: python3 -B scripts/review/update_407_documentation.py exit 0.
2027-01-02T08:50:37Z screen_407_new.py success.

2027-01-02T08:51:35Z inspect_407_sources.py 2632 2701 2702 2925 2668 2737 641 642 643 2674 2675 2676 success; prepare_407.py success.

2027-01-02T08:52:00Z generator/check/sql success; see 407_generation.txt 407_queue_check.txt.

2027-01-02T08:52:06Z root last candidate939 incorporated before test, provisional output preserved. Final generator/check/sql success.

2027-01-02T08:52:26Z external metadata queries documented in decisions and reviewed TSV.

2027-01-02T08:52:40Z restore_407_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg407-metadata-review-final exit0. All standalone validations passed.
- 2027-01-02 08:52:51 UTC — `bash scripts/bash/restore_407_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test407-root` started, base 5a05da82ea9c68ef4d01e017eff085d530597527.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 406, all 23 baseline fingerprints matched. SHA-256: e09f1a9571e1fd257cc3cd19bca215f6e5f946ac1518563cc684b1786b159880  agregation-enriched-2320-407.dump.
- 2027-01-02 08:53:09 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02 08:54 UTC — source 413b13b28e2fd83f67409f75c8eb3eb8d324f2a8; manifest b5148725c15dac33a25bac7fc4089762654a04af. CI [run](https://github.com/arm-x64/agregation-bibliography/actions/runs/53274852681) succeeded; python3 -B scripts/tests/catalogue_manifest_test.py and python3 -B scripts/review/catalogue_manifest.py succeeded, regenerated manifest byte identical, historical work unchanged.
- 08:57 UTC — [Synchronisation](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53274942214) succeeded; staging independently verified against checkpoint 406 at 08:55:39 UTC. [Promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53275090168) succeeded; Explorer commit b2034ad9dd455c5726d02d526884f1d77d8e73a7. python3 -B scripts/review/verify_407_live.py ../catalogue406-root.json https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev exit 0; identical catalogue SHA-256 d17a92702ab23ffdef796386a22b06afbc819c7d506393a892dc4b5cfdbe6cda, graph b1292e50c7a7db861cf700b260f83f6d9fd1fead16a43068a272e0df743f676a. Exact 1250 years, 509 edition labels and 796 ISBN; 2320 books, 3221 sources, 107 edges, 267 paths depth6, 64 held subjects. No account or D1 changes.
