\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[785,2795]::bigint[] AS ids, 2338 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Lothaire 2002, décision utilisateur, option A.' AS reason,
       ARRAY['1fb69f9e-7754-4139-943d-ef4d07f8fa57','cfff5383-eec8-41c7-b14c-cd0394913787']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (785,2795)
        AND authors='M. Lothaire' AND publisher='Cambridge' AND title='Algebraic combinatorics on words'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=2002, edition_label='Relié' WHERE book_id=785;
DELETE FROM book_record WHERE book_id IN (2795);
\ir ../diagnostics/verify_183_lothaire.sql
