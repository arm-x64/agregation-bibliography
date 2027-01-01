# 371 metadata execution journal

- 2027-01-01 21:51:41 UTC — local clone of bb63e9479b569568e90ce1708071099a50f184b4; source closure candidate decisions 1227,1625,1700,1995,1998. No remote writes.
- Passe A indépendante : `python scripts/review/audit_371_archives.py > logs/metadata/371_archive_scan.log`, exit 0, 1575 NULL, 1885 citations, 42 CSV bruts, 6 réparés, 39 PDF/20 HTML exacts, 196 occurrences, 47 non allouées. `bash scripts/review/audit_371_aliases.sh > logs/metadata/371_aliases.log`, exit 0, fichiers restants et liens directs 1995/1998/1700 corroborés. Les deux scripts ont été conservés à l'identique; voir `docs/371_archive_audit.md`. Recherches métadonnées publiques des titres, BnF et éditeurs, sans téléchargement d'ouvrages, ni écriture de catalogue distante.

- 2027-01-01 21:52:17 UTC — generation preliminary 371: exit 0.
- 2027-01-01 21:52:22 UTC — `bash scripts/bash/restore_371_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg371-metadata-review-final` started, base bb63e9479b569568e90ce1708071099a50f184b4.
- Success: 5 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 21:52:43 UTC — validation exit 0. Reports retained in isolated scratch.

- 2027-01-01 21:53:02 UTC — 5-candidate preliminary standalone test exit 0; after root supplied 3 additional confirmed exact manifestations, rebuild for final 8 candidates.

- 2027-01-01 21:53:03 UTC — final eight candidate generation and independent ledger check exit 0.
- 2027-01-01 21:53:08 UTC — `bash scripts/bash/restore_371_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg371-metadata-review-final8` started, base bb63e9479b569568e90ce1708071099a50f184b4.
- Success: 8 ISBN additions only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 21:53:33 UTC — validation exit 0. Reports retained in isolated scratch.
