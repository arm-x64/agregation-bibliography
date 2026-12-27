\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[1535,2928]::bigint[] AS ids, 2312 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Zémor 2000, décision utilisateur, option A.' AS reason,
       ARRAY['061c9508-ec48-4e6d-887b-f428fc6c6018','a5e76aee-6256-4ce5-af5c-af5466a0874c','ba686f3d-588f-4269-8950-b8e6167a72c6','e99604e5-3077-44db-8cf7-99d2e49cdfca','b712cd85-5974-4691-9d83-137592dd0003']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1535,2928)
        AND authors='Gilles ZÉMOR' AND publisher='Cassini' AND lower(title)='cours de cryptographie'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[2017,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=2000 WHERE book_id=1535;
DELETE FROM book_record WHERE book_id IN (2928);
\ir ../diagnostics/verify_212_zemor.sql
