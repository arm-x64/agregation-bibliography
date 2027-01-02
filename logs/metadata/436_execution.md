# Checkpoint 436 — publication and verification log

- 2027-01-02 14:00 UTC: verified baseline main 0b345cadffdf25c18841569e77b0412c84fe7829, work cecf5541f55ef061d5806270e51f69f30ef8f5b4 remains untouched; baseline catalogue SHA-256 82fe1a7d6627adaba53a08ada3d748e98c50d4eb8e5b61478f98c5ec3b4bb334. Separate dated and undated reviews, only source-backed missing metadata; no stock, ISBN transfers, or D1 changes.
- Root undated review: six qualified original-language or translation labels documented in docs/436_undated_edition_review.md; no date or ISBN migrated.
- Root queue reconciliation exit 0
- Documentation update exit 0
- 2027-01-02 14:02:47 UTC — `bash scripts/bash/restore_436_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /tmp/test436-root` started, base 0b345cadffdf25c18841569e77b0412c84fe7829.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 435, all 23 baseline fingerprints matched. SHA-256: d668b05186dda363934bb89b297fc0695d17ff7f5d6e7895ca82de7e843cb2bd  agregation-enriched-2320-436.dump.
- 2027-01-02 14:03:07 UTC — publication validation exit 0. Reports retained in isolated scratch.
