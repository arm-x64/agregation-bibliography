\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[892,2871]::bigint[] AS ids, 2331 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Rudin 1980, décision utilisateur, option B.' AS reason,
       ARRAY['9392552c-3397-4804-8edb-eb2abce1f741','1aae1391-f844-43e9-ac3d-79dac63e4984']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (892,2871)
        AND authors='Walter RUDIN' AND publisher='Masson' AND title='Analyse réelle et complexe'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1980 WHERE book_id=892;
DELETE FROM book_record WHERE book_id IN (2871);
\ir ../diagnostics/verify_191_rudin.sql
