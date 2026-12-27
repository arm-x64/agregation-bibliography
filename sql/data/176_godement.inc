\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[687,2434,2707]::bigint[] AS ids, 2344 AS total, 1 AS holdings, NULL::jsonb AS empty_credits,
       'Godement 1966, décision utilisateur A.' AS reason,
       ARRAY['51b6c3aa-6f81-4bfa-9997-8ee2654e0c3c','7c646428-85db-4473-b9a0-8f4ea29f4573','9ad388d8-656b-45e5-8215-d0b56dc6d182']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (687,2434,2707)
        AND authors='Roger GODEMENT' AND publisher='Hermann' AND lower(replace(title,'’',''''))='cours d''algèbre'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,1966,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1966 WHERE book_id=687;
DELETE FROM book_record WHERE book_id IN (2434,2707);
\ir ../diagnostics/verify_176_godement.sql
