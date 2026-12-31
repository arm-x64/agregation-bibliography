\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[737,2388]::bigint[] AS ids, 2341 AS total, 1 AS holdings, NULL::jsonb AS empty_credits,
       'Ketrane et Elineau 2016, décision utilisateur, option A.' AS reason,
       ARRAY['3a855945-1b79-4202-b090-2704a46a8d7f','0fe8e78f-ced7-49cd-9bed-e442133ece76','f08b52d3-5855-4709-8a84-1eb798f2d810']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (737,2388)
        AND authors='Hassina KETRANE; Laëtitia ELINEAU' AND publisher='Dunod' AND title LIKE 'Épreuve orale d%exemples et d%exercices %CAERPA mathématiques'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,2016]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=2016,notes=concat_ws(chr(10),notes,(SELECT notes FROM book_record WHERE book_id=2388)) WHERE book_id=737;
DELETE FROM book_record WHERE book_id IN (2388);
\ir ../diagnostics/verify_180_ketrane.sql
