
- 2027-01-02T01:30:53+01:00: `python scripts/review/audit_382_physical_cutoffs.py > logs/metadata/382_physical_cutoffs.txt 2>&1`; exit 0. All HOLD historical physical-source screen.

- 2027-01-02T01:31:39+01:00: `python scripts/review/check_382_cutoff_authority.py 9782711722327 9782100530502`; exit 0. National exact print evidence.

- 2027-01-02T01:33:01+01:00: `python scripts/review/build_metadata_382.py && python scripts/review/metadata_382.py ../catalogue381-root.json data/review/editions-382.csv && python scripts/review/build_metadata_382.py sql && python scripts/review/isbn_queue_382.py ../catalogue381-root.json && python scripts/review/check_isbn_382_queue.py`; exit 0. All new scripts.
