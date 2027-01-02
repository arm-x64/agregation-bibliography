
- 2027-01-02T01:10:38+01:00: `python scripts/review/audit_381_reprints.py > logs/metadata/381_reprint_screen.txt 2>&1`; exit 0. Read-only complete ledger screen.

- 2027-01-02T01:11:31+01:00: `python scripts/review/check_381_reprint_authority.py 9782705663827 9782705664251 9782705652388 9782853947251`; exit 0. National exact printing metadata.

- 2027-01-02T01:12:03+01:00: `python scripts/review/audit_381_reprints.py` correction: field305 literal context, not bare notice ID; exit 0.

- 2027-01-02T01:12:28+01:00: `python scripts/review/build_metadata_381.py && python scripts/review/metadata_381.py ../catalogue380-root.json data/review/editions-381.csv && python scripts/review/build_metadata_381.py sql && python scripts/review/isbn_queue_381.py ../catalogue380-root.json && python scripts/review/check_isbn_381_queue.py`; exit 0. All new scripts, preserve prior files.
