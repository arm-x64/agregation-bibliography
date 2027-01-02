
- 2027-01-02T01:50:54+01:00: `python scripts/review/audit_383_bibliography_cutoffs.py > logs/metadata/383_bibliography_cutoffs.txt 2>&1`; exit 0. All HOLD fixed-authored-date screen.

- 2027-01-02T01:52:02+01:00: Relecture ciblée des 7 indices de chevauchement, 3 chaînes ultérieures et candidats Li/Freslon ; sources publiques et restrictions consignées dans docs/383_authored_bibliography_audit.md ; zéro ajout.

- 2027-01-02T01:52:59+01:00: `python scripts/review/check_383_1300_authority.py 9782100496143`; exit 0. Public national authority.

- 2027-01-02T01:53:28+01:00: `python scripts/review/build_metadata_383.py && python scripts/review/metadata_383.py ../catalogue382-root.json data/review/editions-383.csv && python scripts/review/build_metadata_383.py sql && python scripts/review/isbn_queue_383.py ../catalogue382-root.json && python scripts/review/check_isbn_383_queue.py`; exit 0. New exact target only.
