\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[755,2770]::bigint[] AS ids, 2339 AS total, 1 AS holdings, NULL::jsonb AS empty_credits,
       'Lang 1993, décision utilisateur, option B.' AS reason,
       ARRAY['1b39b9a4-8189-4e25-b39e-1da388861161','5fcec1af-d0e1-43b7-9118-2ec48cf8ef31']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (755,2770)
        AND authors='Serge LANG' AND publisher IN ('Addison Wesley','Addison-Wesley') AND title='Algebra'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1993, edition_label='3e édition' WHERE book_id=755;
DELETE FROM book_record WHERE book_id IN (2770);
\ir ../diagnostics/verify_182_lang.sql
