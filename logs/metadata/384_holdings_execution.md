
- 2027-01-02T02:10:46+01:00: `python scripts/review/audit_384_holdings_rows.py > logs/metadata/384_holdings_rows.txt 2>&1`; exit 1. All historical raw row candidate mapping, no edit.

- 2027-01-02T02:11:00+01:00: `python scripts/review/audit_384_holdings_rows.py` rerun after replacing unavailable bs4 with standard HTMLParser; exit 0.

- 2027-01-02T02:11:42+01:00: `python scripts/review/audit_384_holdings_rows.py` refined candidate ranking, carry repeated-author ellipsis, keep title columns preceding cote, token overlap only screening; exit 0.

- 2027-01-02T02:11:55+01:00: `python scripts/review/audit_384_holdings_rows.py` fix candidate-specific author indicator and preserve numeric title discriminator; exit 0.

- 2027-01-02T02:12:19+01:00: `python scripts/review/check_384_bremaud_authority.py 9783540314219`; exit 0. National exact print.

- 2027-01-02T02:12:53+01:00: `python scripts/review/build_metadata_384.py && python scripts/review/metadata_384.py ../catalogue383-root.json data/review/editions-384.csv && python scripts/review/build_metadata_384.py sql && python scripts/review/isbn_queue_384.py ../catalogue383-root.json && python scripts/review/check_isbn_384_queue.py`; exit 0. New exact target only.

- 2027-01-02T02:13:24+01:00: `bash scripts/bash/restore_384_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg384-metadata-review-final > ../pg384-metadata-review-final.log 2>&1`; exit 0.
