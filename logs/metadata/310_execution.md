# Migration 310 execution

- Execution: 2026-12-24 23:27 UTC.
- Command: `python3 scripts/review/run_standalone_author_review.py ../bib-pg17-20261224/root/usr/lib/postgresql/17/bin ../bib-pg17-20261224/cluster ../bib-pg17-20261224/batch093 sql/data/310_metadata_jury_print_probability_geometry_preview.sql sql/data/310_metadata_jury_print_probability_geometry.sql sql/10_validate_database.sql sql/diagnostics/audit_metadata_final_checkpoint.sql sql/diagnostics/audit_reviewed_metadata.sql`.
- Target: isolated PostgreSQL 17 review cluster, base 4177652904ac75e6a443af476412937cd808108b.
- SUCCESS (exit 0): rollback preview, application, global validation and both audits reported SUCCESS; twelve print ISBNs and ten publication years supplied; 2,310 records, 3,082 imports, 3,211 citations, 564 stock rows, 1,203 author authorities and 3,859 credits preserved. Protected fingerprints unchanged.
- Complete append-only execution entry retained locally; the existing remote historical journal was not changed while its revision awaits an editorial decision.
