
- 2027-01-02T00:51:20+01:00: `python scripts/review/audit_380_reference_keys.py > logs/metadata/380_key_screen.txt 2>&1`; exit 0. Baseline 379, read-only isolated audit.

- 2027-01-02T00:52:30+01:00: `python scripts/review/reconcile_380_key_cohorts.py > logs/metadata/380_key_cohort.txt 2>&1`; exit 0. All six key sources joined, contextual candidate references remain non-authoritative.

- 2027-01-02T00:53:10+01:00: `python scripts/review/check_380_carton_authority.py > logs/metadata/380_carton_authority.txt 2>&1`; exit 0. Read-only authority checks, no write.

- 2027-01-02T00:53:52+01:00: `python scripts/review/build_metadata_380.py`; exit 0. Saved new generator/checker files.

- 2027-01-02T00:53:52+01:00: `python scripts/review/metadata_380.py ../catalogue379-root.json data/review/editions-380.csv`; exit 0. Exact ISBN only; guard against equivalent ISBN.

- 2027-01-02T00:53:52+01:00: `python scripts/review/build_metadata_380.py sql`; exit 0. SQL and test files created.

- 2027-01-02T00:53:52+01:00: `python scripts/review/isbn_queue_380.py ../catalogue379-root.json`; exit 0. New queue380 generated.

- 2027-01-02T00:53:52+01:00: `python scripts/review/check_isbn_380_queue.py`; exit 0.

- 2027-01-02T00:54:25+01:00: `bash scripts/bash/restore_380_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg380-metadata-review-final > ../pg380-metadata-review-final.log 2>&1`; exit 0. PostgreSQL isolated.

- 2027-01-02T00:54:39+01:00: Re-ran exact `python scripts/review/reconcile_380_key_cohorts.py > logs/metadata/380_key_cohort.txt 2>&1`; exit 0. Update A10 positive 188.

- 2027-01-02T00:54:39+01:00: Re-ran `python scripts/review/metadata_380.py ../catalogue379-root.json data/review/editions-380.csv`; exit 0. Correct actual PDF page18 (printed17).

- 2027-01-02T00:54:39+01:00: Re-ran `python scripts/review/build_metadata_380.py sql`; exit 0. Regenerate canonical guard.

- 2027-01-02T00:54:39+01:00: Re-ran `python scripts/review/isbn_queue_380.py ../catalogue379-root.json && python scripts/review/check_isbn_380_queue.py`; exit 0. Final four targeted.
