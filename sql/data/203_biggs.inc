\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[1031,2589]::bigint[] AS ids, 2322 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Biggs 2002, décision utilisateur, option C.' AS reason,
       ARRAY['bee654f4-842c-4feb-bc7b-b88dda5833f8','7b077db9-9f74-4a3c-bf6c-858f78b6b43f']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1031,2589)
        AND authors='Norman L. BIGGS' AND publisher='Oxford Science Publications' AND lower(title)='discrete mathematics'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=2002, edition_label='2e édition' WHERE book_id=1031;
DELETE FROM book_record WHERE book_id IN (2589);
\ir ../diagnostics/verify_203_biggs.sql
