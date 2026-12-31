\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[1086,2923]::bigint[] AS ids, 2313 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Wilf 1994, décision utilisateur, option A.' AS reason,
       ARRAY['18f82328-5d90-45f2-a40f-9938f553a02b','c2a29196-03ee-451a-bf9a-ec7e7818b2d7','b720be42-1ed5-470d-934e-faa846988e38']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1086,2923)
        AND authors='Herbert S. WILF' AND publisher='Academic Press' AND lower(title)='generatingfunctionology'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1994, edition_label='2e édition' WHERE book_id=1086;
DELETE FROM book_record WHERE book_id IN (2923);
\ir ../diagnostics/verify_211_wilf.sql
