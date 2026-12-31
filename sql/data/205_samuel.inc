\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[1067,2496,2875]::bigint[] AS ids, 2320 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Samuel 1971, décision utilisateur, option A.' AS reason,
       ARRAY['8e5e31b3-f372-4dc6-a83d-82c4be1b3096','d77ffe94-9f91-41bb-8ae3-cd44c89c888b','249d6917-e91d-4e73-a540-cfe7c3eec986','64c178d2-1c7f-402b-a7f3-81974d8a70ce','7c7d7ea6-e8bc-4bd5-8c16-bd70df57c606','c160acea-c6b3-41cd-bd4e-1064c41324f7','2d36b179-47d6-4fac-bf8e-e92c8e98ccf8']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1067,2496,2875)
        AND authors='Pierre SAMUEL' AND publisher='Hermann' AND lower(title)='théorie algébrique des nombres'
        AND isbn IS NULL AND edition_label IS NOT DISTINCT FROM CASE WHEN book_id=2496 THEN '2e édition' END) IS DISTINCT FROM ARRAY[NULL,1971,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1971, edition_label='2e édition' WHERE book_id=1067;
DELETE FROM book_record WHERE book_id IN (2496,2875);
\ir ../diagnostics/verify_205_samuel.sql
