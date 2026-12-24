# Migration 311 execution

- Execution: 2026-12-24 23:47 UTC.
- Command: `python3 scripts/review/run_standalone_author_review.py ../bib-pg17-20261224/root/usr/lib/postgresql/17/bin ../bib-pg17-20261224/cluster ../bib-pg17-20261224/batch094 sql/data/311_metadata_jury_classic_series_preview.sql sql/data/311_metadata_jury_classic_series.sql sql/10_validate_database.sql sql/diagnostics/audit_metadata_final_checkpoint.sql sql/diagnostics/audit_reviewed_metadata.sql`.
- Target: isolated PostgreSQL 17 review cluster, base cc4a1e9024cf8ce3d8725be4e1295eaf5b26b63f.
- FAILURE: rollback preview rejected an ISBN equivalent already in the catalogue; runner exit 1 despite backend exit 0. No update was applied. Exact attempted preview preserved in `sql/diagnostics/attempts/311_metadata_jury_classic_series_preview_attempt1.sql`. Investigate existing ISBN before retry.

- Execution: 2026-12-24 23:47 UTC.
- Command: `python3 scripts/review/run_standalone_author_review.py ../bib-pg17-20261224/root/usr/lib/postgresql/17/bin ../bib-pg17-20261224/cluster ../bib-pg17-20261224/batch094b sql/data/311_metadata_jury_classic_series_preview.sql sql/data/311_metadata_jury_classic_series.sql sql/10_validate_database.sql sql/diagnostics/audit_metadata_final_checkpoint.sql sql/diagnostics/audit_reviewed_metadata.sql`.
- Target: isolated PostgreSQL 17 review cluster, base cc4a1e9024cf8ce3d8725be4e1295eaf5b26b63f.
- SUCCESS (exit 0): removed 686, since 3025 already has the candidate ISBN; no merge. Rollback preview, application, global validation and both audits reported SUCCESS; nine ISBNs and seven publication years supplied; 2,310 records, 3,082 imports, 3,211 citations, 564 stock rows, 1,203 author authorities and 3,859 credits preserved. Protected fingerprints unchanged.
- Complete append-only execution entry retained locally; the existing remote historical journal was not changed while its revision awaits an editorial decision.
