\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[937,2913]::bigint[] AS ids, 2325 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Vauthier et Prat 1994, décision utilisateur, option A.' AS reason,
       ARRAY['850bb09a-98a8-4fe6-af24-523ca0a1ac88','d236bea5-808b-47d3-aff4-99372db87645']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (937,2913)
        AND authors='Jacques VAUTHIER; Jean-Jacques PRAT' AND publisher='Masson' AND replace(title,chr(39),'’')='Cours d’Analyse Mathématique de l’Agrégation'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1994, edition_label='2e édition' WHERE book_id=937;
DELETE FROM book_record WHERE book_id IN (2913);
\ir ../diagnostics/verify_199_vauthier.sql
