\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[788,2798]::bigint[] AS ids, 2337 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Macki et Strauss 1982, décision utilisateur, option A.' AS reason,
       ARRAY['fd5324d1-14d7-4bd7-9fcf-da45db6fcb9d','e58a3d7c-eda8-4799-aa47-442acba8620c']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (788,2798)
        AND authors='Jack MACKI; Aaron STRAUSS' AND publisher='Springer' AND lower(title)='introduction to optimal control theory'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1982, edition_label='Relié' WHERE book_id=788;
DELETE FROM book_record WHERE book_id IN (2798);
\ir ../diagnostics/verify_184_macki.sql
