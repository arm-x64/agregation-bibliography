- 2027-01-02 10:31:43 UTC: python3 -B scripts/review/inspect_417_sources.py 839 950 951 1372 1059 961 959 2679 97 80 187 516 1429 1430 1434 1561 1854 exit 0.
- 2027-01-02 10:32:20 UTC: python3 -B scripts/review/count_417_queue_status.py data/review/date-edition-queue-416.csv ../catalogue416-root.json exit 0.
- 2027-01-02 10:32:41 UTC: independent knownISBN cohort reviewed, no authoritative new ordinals. Cross-format primary publisher records of 1429/1430/1561/1854 verified. See docs/417_known_isbn_edition_review.md. No date/ISBN changes.

- 2027-01-02 10:32:46 UTC: python3 -B scripts/review/check_date_edition_417_queue_root.py ../catalogue416-root.json exit 0.

- 2027-01-02 10:32:51 UTC: python3 -B scripts/review/update_417_documentation.py exit 0.

- 2027-01-02 10:33:25 UTC: independent agent PG17.12 exit0, six expected rejection tests, artifacts preserved. See [agent execution](417_metadata_execution.md) and [test](417_metadata_test.txt).
- 2027-01-02 10:33:25 UTC — `bash scripts/bash/restore_417_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test417-root` started, base 66f20654e4855bc2776bb7c29864651784bbe444.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 416, all 23 baseline fingerprints matched. SHA-256: 9920642d44958df7485f3f1f0fa7b1b81c4c0623ad4e26dccc56536d247cf099  agregation-enriched-2320-417.dump.
- 2027-01-02 10:33:44 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02 10:33:52 UTC: git diff --cached --check initially returned exit2 for trailing whitespace in docs/417_metadata.md; removed whitespace only, no migration or dump change.

- 10:34:44 UTC: `python3 -B scripts/tests/catalogue_manifest_test.py` and `python3 -B scripts/review/catalogue_manifest.py` exit0; source 6ad7d85c80a1587c5557706b60892dfb5ab74a01, manifest 6fc2708a6ad2cb20eaa33603f59dec0f78bc962e, [manifest CI](https://github.com/arm-x64/agregation-bibliography/actions/runs/53285352533) success, local byte-identical, work unchanged.
- 10:37:24 UTC [sync](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53285451365) success; `python3 -B scripts/review/verify_417_live.py ../catalogue416-root.json https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` verified staging. 10:38:57 UTC [promotion](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53285692302) success; same verification script with `https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` exit0, catalogue SHA b38069063b871dc9f0190dbaebff4cc4a195ed8353f1014a070022c0da365748 graph 5eb427f0e086e7a510b57e2af6cc8f36e593bc8407d7040f6d9ef35b3b635d84 identical all three. 2320/3221/107/267/depth6, 1261 years, 591 editions,796 ISBN,64 subjects NULL. No D1 writes or stock changes. IE synced 14d8d4a67a7b89797ba51ea1a8b690e9548ffaf6.
