- 2027-01-02 07:02:49 UTC — Revue manuelle des titres historiques distinctifs, huit propositions de date transmises et quatre réserves (voir docs/397_historical_volume_review.md). Sources éditeur, universitaires, nationales et recensions; aucun transfert ISBN.
- 2027-01-02 07:03:13 UTC — Queue reconciliation `python3 -B scripts/review/check_date_edition_397_queue.py ../catalogue396-root.json` and documentation generator `python3 -B scripts/review/update_397_documentation.py`, exit 0.
- 2027-01-02 07:03:39 UTC — `bash scripts/bash/restore_397_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test397-root` started, base 1b1debd7bb175d2454db84a8a7d9f86910a00f6d.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 396, all 23 baseline fingerprints matched. SHA-256: 4d5faa78b3bf095f9ed7fc0cb64cd29e94919219fd499ec4fff248436b79b870  agregation-enriched-2320-397.dump.
- 2027-01-02 07:03:53 UTC — publication validation exit 0. Reports retained in isolated scratch.

2027-01-02T07:01:59Z inspect candidate fields (script: scripts/review/inspect_397_candidates.py; command recorded by task, output in 397_candidates_inspection.txt). Success. Baseline 1b1debd.

2027-01-02T07:02:48Z prepare_397_builders.py exit 0.

2027-01-02T07:02:59Z build_metadata_397.py ../catalogue396-root.json exit 0.

2027-01-02T07:03:09Z build_397_sql_tests.py exit 0.

2027-01-02T07:03:10Z check_date_edition_397_queue.py ../catalogue396-root.json exit 0.

2027-01-02T07:03:24Z inspect_397_sources.py exit 0. Read-only original CSV citations, output 397_original_citations.txt.

2027-01-02T07:03:30Z scripts/bash/restore_397_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg397-metadata-review-final exit 0 (log 397_pg17_tests.txt).
- 2027-01-02 07:05 UTC — source d6feac52eb399a1fe85ddb33be165df3178a4d74; manifest a069f5f00de7095eb7d57e594a35105b4b5f7915; CI [run](https://github.com/arm-x64/agregation-bibliography/actions/runs/53263859427) succeeded, local regenerated manifest byte identical. Historical work pin unchanged.
- 07:08 UTC — Synchronisation [run](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53263975659) and promotion [run](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53264104422) succeeded; Explorer commit c38c28a9a490b19f5f2a2d66d0994fd8aaa5c60c. Independent `python3 -B scripts/review/verify_397_live.py ../catalogue396-root.json https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev` exit 0 on all three endpoints, catalogue SHA-256 b035821689b247cf61d599634222942221668dd3885a8b7e11585e12f2dd9c87, graph 39a46191346e2bfa08ad14fb7e5cbc8f5185f1969284dd943061202820021dc9. Exact 1226 years/444 editions/795 ISBN, unchanged 107 dependencies; no account or D1 changes.
