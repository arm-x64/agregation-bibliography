# Checkpoint 333 — combined integration

- 2027-01-01 14:42:35 UTC — `python3 -B scripts/review/review_333_labels.py ../bib-333-subjects/data/review/domaines-333.csv`: exit 0, heuristic flags for manual reviewer only.
- 2027-01-01 14:42:54 UTC — final subject CSV spot review: `python3 -B scripts/review/review_333_labels.py ../bib-333-subjects/data/review/domaines-333.csv`, exit 0. Broad-title flags examined; algebra title “anneaux, corps, résultant” is explicit. No evidence of non-subject guessing.
- Cross-review of the graph and subject evidence found two transposed evidence URLs for Sakarovitch 898 and Cormen 1550; requested correction and repeat validation before integration.
- Verified BnF exact record for Cormen (2010 ISBN 9782100545261) and Chlef exact record for Sakarovitch (2003 ISBN 9782711748075); the corrected CSV source mapping is included in the test.
- 2027-01-01 14:44:35 UTC — `bash scripts/bash/restore_333_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test333-combined` started, base da9ed63a6706f0b78818f766028a9f48c84ba687.
- Success: combined catalogue counts verified; 20 protected fingerprints, no changes to unreviewed fields, exact undo and replay, independent restore and undo to 332, all 23 fingerprints matched. SHA-256: 0cf24d10c213dbba4459aebfc44339da0525cbf30855f4286645bcad81523602  agregation-enriched-2320-333.dump.
- 2027-01-01 14:44:58 UTC — integration exit 0. Reports retained in isolated scratch.
