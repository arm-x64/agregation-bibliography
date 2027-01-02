- 2027-01-02 10:20:50 UTC: python3 -B scripts/review/screen_416_known_isbn.py exit 0.
- 2027-01-02 10:21:19 UTC: python3 -B scripts/review/check_416_known_isbn.py exit 0.
- 2027-01-02 10:21:42 UTC: python3 -B scripts/review/inspect_416_sources.py 557 538 1446 1034 703 601 2645 694 695 1038 487 320 852 133 exit 0.
- 2027-01-02 10:21:55 UTC: independent sources reviewed, docs/416_known_isbn_edition_review.md; three precise edition qualifiers forwarded. All ten national records resolved.

- 2027-01-02 10:22:17 UTC: python3 -B scripts/review/check_date_edition_416_queue_root.py ../catalogue415-root.json exit 2.

- 2027-01-02 10:22:25 UTC: correction: preceding exit2 happened at pre-copy cmp, agent used different research scripts; queue check not executed until below.

- 2027-01-02 10:22:25 UTC: python3 -B scripts/review/check_date_edition_416_queue_root.py ../catalogue415-root.json exit 0.

- 2027-01-02 10:22:28 UTC: python3 -B scripts/review/update_416_documentation.py exit 0.

- 2027-01-02 10:23:04 UTC: independent agent PG17.12 exit0, six expected rejection tests, artifacts preserved. See [agent execution](416_metadata_execution.md) and [test](416_metadata_test.txt).
- 2027-01-02 10:23:04 UTC — `bash scripts/bash/restore_416_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test416-root` started, base 029c8d00697fc616ba1b64873a4c4545b6b51b62.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 415, all 23 baseline fingerprints matched. SHA-256: 47ab20b89b6b390e2978afab5f082477bdbfb3f19969a89b6e892899ab66eb26  agregation-enriched-2320-416.dump.
- 2027-01-02 10:23:19 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02 10:23:26 UTC: git diff --cached --check initially returned exit2 for trailing whitespace in docs/416_metadata.md; removed whitespace only, no migration or dump change.

- 10:24:08 UTC: `python3 -B scripts/tests/catalogue_manifest_test.py` and `python3 -B scripts/review/catalogue_manifest.py` exit0; source d1b50108676f1afa3c2906a555a81f3546b5a27b, manifest 2ab97c00d7f322c2a0dccf4101f4bf610a7443d5, [manifest CI](https://github.com/arm-x64/agregation-bibliography/actions/runs/53284237600) success, local byte-identical, work unchanged.
- 10:26:04 UTC [sync](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53284327129) success; `python3 -B scripts/review/verify_416_live.py ../catalogue415-root.json https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` verified staging. 10:27:59 UTC [promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53284521971) success; same verification script with `https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` exit0, catalogue SHA 0955f684328b1551e945706e3b932ca6fa73474b6ac72a6220c9be0e9375396d, graph SHA b7cc77820ccf2781ab3a6d835a8f3a452c057deb587181baf5a6c02a788a997d identical all three. 2320/3221/107/267/depth6, 1261 years, 582 editions,796 ISBN,64 subjects NULL. No D1 writes or stock changes. IE synced c3a4ab95b72fdd2141b5149a13bea5db51e5b15f.
