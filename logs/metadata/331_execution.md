# Checkpoint 331 — domain enrichment


- 2027-01-01 14:06:11 UTC — `scripts/bash/prepare_331_review.sh /workspace/scratch/f5694eebb020/pg331-review` started on isolated checkpoint 330, base 03d75dfdb063fad44b5985170cf2ce7a09ff2ba8.
- 330 SHA-256 and 23 fingerprints matched; candidate CSV exported.
- 2027-01-01 14:06:21 UTC — review exit 0. Reports retained in isolated scratch.
- 2027-01-01 14:07:08 UTC — subjects_331.py ../pg331-review/candidates.csv data/review/domaines-331.csv exit 0. Review result: 70 3364ec4903be74da6c6e1f7e662897646f296d0c2ba2b062c0dc1f4caff6ac68.
- 2027-01-01 14:07:49 UTC — `bash scripts/bash/restore_331_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test331` started, base 03d75dfdb063fad44b5985170cf2ce7a09ff2ba8.
- 2027-01-01 14:07:49 UTC — validation exit 1. Reports retained in isolated scratch.
- First validation stopped at initdb: extracted share path contained usr twice; no database written.
- 2027-01-01 14:07:53 UTC — `bash scripts/bash/restore_331_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test331-b` started, base 03d75dfdb063fad44b5985170cf2ce7a09ff2ba8.
- Success: 70 subjects; 21 protected fingerprints, all unmodified catalogue fields, 90 pairs/depth 6, 4 expected refusals, preview, undo, replay, exported archive restored, all 23 fingerprints matched, restored undo identical to 330. SHA-256: cb908e683342b6cefcc9e7bd041cd5e613731dbe2bddc564ac1fe92b6039c5f2  agregation-enriched-2320-331.dump.
- 2027-01-01 14:08:12 UTC — validation exit 0. Reports retained in isolated scratch.
- 2027-01-01 14:10:05 UTC — `python3 -B scripts/tests/catalogue_manifest_test.py`: SUCCESS, historical pins 320–330 and synthetic release, checksum, counts, downgrade and immutability tests passed.
- 2027-01-01 14:10:06 UTC — `python3 -B scripts/review/catalogue_manifest.py`: SUCCESS, actual 331 release manifest generated from its archived commit.
- 2027-01-01 14:10:10 UTC — `python3 -B scripts/review/catalogue_manifest.py --stdout | cmp catalogue-latest.json -` and `python3 -B scripts/review/catalogue_manifest.py --checkpoint 330` compared to original manifest: SUCCESS, actual 331 idempotent and historical 330 byte-identical.
- 2027-01-01T14:12:05Z — direct Git push failed because GitHub CLI credentials were unavailable. Recreated the tested archive/SQL/documentation tree via the authorized GitHub connection; all 20 blob IDs and the tree ID match the local tested commit. Remote source commit 4a56920714e3a26816289779a96546a3cf12f075; manifest uses its actual UTC commit time.
