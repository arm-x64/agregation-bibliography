\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[1085,2922]::bigint[] AS ids, 2314 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Whittaker et Watson 1996, décision utilisateur, option A.' AS reason,
       ARRAY['18f82328-5d90-45f2-a40f-9938f553a02b','92b32f91-0803-4c41-9599-355110a8bd02']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1085,2922)
        AND authors='Edmund T. WHITTAKER; George N. WATSON' AND publisher='Cambridge' AND lower(title)='a course of modern analysis'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1996, edition_label='4e édition' WHERE book_id=1085;
DELETE FROM book_record WHERE book_id IN (2922);
\ir ../diagnostics/verify_210_whittaker.sql
