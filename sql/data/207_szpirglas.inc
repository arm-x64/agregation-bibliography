\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[1080,2895]::bigint[] AS ids, 2317 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Szpirglas 2001, décision utilisateur, option A.' AS reason,
       ARRAY['9d20dcb7-c656-4502-a225-73c4aa2e72de','b00295a9-a7c3-43c6-8db5-37410ee4808e']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1080,2895)
        AND authors='Aviva SZPIRGLAS' AND publisher='Cassini' AND replace(lower(title),chr(39),'’')='exercices d’algèbre'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=2001, edition_label='1re édition' WHERE book_id=1080;
DELETE FROM book_record WHERE book_id IN (2895);
\ir ../diagnostics/verify_207_szpirglas.sql
