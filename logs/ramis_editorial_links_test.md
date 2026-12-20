# Ramis editorial links: isolated verification, 2026-12-20 UTC

Test: PostgreSQL 17 development replay, starting at commit `23c0668`.

1. Ran `sql/diagnostics/inspect_ramis_source_links.sql` and verified that import row 138 bore the short citation and had no associated holdings, authors, or dependencies on its placeholder book.
2. Ran `sql/data/18_ramis_two_editorial_links_preview.sql`. The guarded transaction succeeded and rolled back.
3. Ran `sql/data/18_ramis_two_editorial_links_apply.sql`, `sql/diagnostics/verify_ramis_editorial_links.sql`, and `sql/10_validate_database.sql`. All succeeded. The original source now links to exactly the two existing books, the placeholder was archived, and the original source text, holdings, and dependencies were preserved. No new books were created.
