\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[941,3063]::bigint[] AS ids, 2324 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Wagschal 2012, décision utilisateur, option A.' AS reason,
       ARRAY['18bd70c9-2ad8-48c4-9a5c-d11d94285799','cdb70f7c-7c99-404e-adb5-8003d8e15855']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (941,3063)
        AND authors='Claude WAGSCHAL' AND publisher='Hermann' AND lower(title)='topologie et analyse fonctionnelle'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,2012]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=2012, edition_label='Nouvelle édition revue et augmentée' WHERE book_id=941;
DELETE FROM book_record WHERE book_id IN (3063);
\ir ../diagnostics/verify_201_wagschal.sql
