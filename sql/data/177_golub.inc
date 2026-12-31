\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[688,2711]::bigint[] AS ids, 2342 AS total, 1 AS holdings, NULL::jsonb AS empty_credits,
       'Golub et Van Loan 1996, décision utilisateur, année ISBN du jury interne 2020.' AS reason,
       ARRAY['821a4c88-0f20-4ae4-ae4d-8ed7d2f2932b','231b85b1-5e4e-4cd1-a645-7c5682bab840']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (688,2711)
        AND authors='Gene H. GOLUB; Charles F. VAN LOAN' AND publisher='Wiley' AND title='Matrix computations'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1996 WHERE book_id=688;
DELETE FROM book_record WHERE book_id IN (2711);
\ir ../diagnostics/verify_177_golub.sql
