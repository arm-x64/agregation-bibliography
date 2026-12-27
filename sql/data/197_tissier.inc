\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[926,2904]::bigint[] AS ids, 2326 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Tissier 1995, décision utilisateur, option B.' AS reason,
       ARRAY['b47b3979-553f-43f6-9b46-acfa8eb6799a','30bac372-a449-4465-9b28-1d95e08932dc']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (926,2904)
        AND authors='Alain TISSIER' AND publisher='Bréal' AND replace(title,' :',':')='Mathématiques générales: exercices avec solutions'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1995, edition_label='2e édition' WHERE book_id=926;
DELETE FROM book_record WHERE book_id IN (2904);
\ir ../diagnostics/verify_197_tissier.sql
