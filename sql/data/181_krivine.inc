\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[749,2763]::bigint[] AS ids, 2340 AS total, 1 AS holdings, NULL::jsonb AS empty_credits,
       'Krivine 1972, décision utilisateur, option B.' AS reason,
       ARRAY['2b238cd3-b266-4862-bbcd-b4a80a89ca96','98c0aad1-bd75-442e-93b7-a558aa9de238']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (749,2763)
        AND authors='Jean-Louis KRIVINE' AND publisher='PUF' AND title='Théorie axiomatique des ensembles'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1972, edition_label='2e édition revue et augmentée' WHERE book_id=749;
DELETE FROM book_record WHERE book_id IN (2763);
\ir ../diagnostics/verify_181_krivine.sql
