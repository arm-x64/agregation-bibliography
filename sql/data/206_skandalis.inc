\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[1071,2893]::bigint[] AS ids, 2318 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Skandalis 2001, décision utilisateur, option A.' AS reason,
       ARRAY['9d20dcb7-c656-4502-a225-73c4aa2e72de','768eff2b-2685-4dd2-aa8d-cc1e31901081']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1071,2893)
        AND authors='Georges SKANDALIS' AND publisher='Dunod' AND lower(title)='topologie et analyse'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=2001 WHERE book_id=1071;
DELETE FROM book_record WHERE book_id IN (2893);
\ir ../diagnostics/verify_206_skandalis.sql
