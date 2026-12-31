\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[1082,1531]::bigint[] AS ids, 2316 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Tauvel 2000, décision utilisateur, option B.' AS reason,
       ARRAY['9d20dcb7-c656-4502-a225-73c4aa2e72de','852b05ee-88e1-40e4-adbb-a9338cb9fb03']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1082,1531)
        AND authors='Patrice TAUVEL' AND publisher='Dunod' AND lower(title)='cours de géométrie'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,2000]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=2000 WHERE book_id=1082;
DELETE FROM book_record WHERE book_id IN (1531);
\ir ../diagnostics/verify_208_tauvel.sql
