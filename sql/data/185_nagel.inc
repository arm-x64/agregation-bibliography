\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[826,2834]::bigint[] AS ids, 2336 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Nagel et al. 1989, décision utilisateur, option A.' AS reason,
       ARRAY['fcfb319a-a270-446d-82d4-5f92bc9c74da','5f459820-cb04-413c-83e9-0c286b939c5c']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (826,2834)
        AND authors='Ernest NAGEL; James R. NEWMAN; Kurt GÖDEL; Jean-Yves GIRARD' AND publisher='Seuil' AND title='Le théorème de Gödel'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1989, edition_label='Grand format' WHERE book_id=826;
DELETE FROM book_record WHERE book_id IN (2834);
\ir ../diagnostics/verify_185_nagel.sql
