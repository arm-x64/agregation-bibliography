# Checkpoint 434 — publication and verification log

- 2027-01-02 13:42 UTC: verified baseline main 57906d1d215d194b7d529655dfc62fc748b21fab, work cecf5541f55ef061d5806270e51f69f30ef8f5b4 remains untouched; baseline catalogue SHA-256 5936dac058fd007feec04180a31a7a16029ed1114bfbc35428471ff6c68028b4. Separate dated and undated reviews, only source-backed missing metadata; no stock, ISBN transfers, or D1 changes.
- Root undated review: 192 French translation invariant; four holds recorded in date-edition-review-434-root.tsv. Evidence in docs/434_undated_edition_review.md.
- Root queue reconciliation exit 0
- Documentation update exit 0
- 2027-01-02 13:44:49 UTC — `bash scripts/bash/restore_434_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /tmp/test434-root` started, base 57906d1d215d194b7d529655dfc62fc748b21fab.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 433, all 23 baseline fingerprints matched. SHA-256: d18f1e80b8b0282b8beb08956b208a3d5b0146e79ff91709ffadbcc630e21bb6  agregation-enriched-2320-434.dump.
- 2027-01-02 13:45:04 UTC — publication validation exit 0. Reports retained in isolated scratch.
