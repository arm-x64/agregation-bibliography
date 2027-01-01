# Checkpoint 338 — ISBN et année bibliographique (lot indépendant)

Base publique : checkpoint 337, main 7c26dd9a4c16327e70c39624a4045141b42cdd3c.
Projection catalogue SHA-256 83154f5e1ceab8210117b5b644398e6bbc7a1d5c0eca26b3e4eb9d73d9244b49.
15 e6405ff0a497d08f5ced8c3f321ec5b7e822838ad79c899a739303533bceaf54
ISBN: 14 year: 1 edition: 0

- 2027-01-01 16:24:55 UTC : python scripts/review/metadata_338.py ../catalogue337.json data/review/editions-338.csv ; code retour 0 ; revue locale, aucune mutation distante.
- 2027-01-01 16:25:51 UTC — `bash scripts/bash/restore_338_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg338-metadata-review` started, base 7c26dd9a4c16327e70c39624a4045141b42cdd3c.
- Success: 14 ISBN + 1 year; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 16:26:11 UTC — validation exit 0. Reports retained in isolated scratch.

- 2027-01-01 16:27:08 UTC : contrôle manuel de la citation brute 1075, ligne de données 406 (rapport jury 2026), aucune date indiquée ; ISBN déjà présent dans 337 ; décision année d’édition 2011.
