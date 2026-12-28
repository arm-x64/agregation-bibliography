\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[3037,2789]::bigint[] AS ids, 2311 AS total, 0 AS holdings, '[]'::jsonb AS empty_credits,
       'Lelong-Ferrand et Arnaudiès 1977, décision utilisateur, option B.' AS reason,
       ARRAY['68e4fe95-4504-4599-ab8b-16bedd99bddd','c6ee44d8-b5f9-4a1b-8583-8dea78b518cd','9ed85292-abda-4b8d-b5fa-6287ae299fa4']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id DESC) FROM book WHERE book_id IN (3037,2789)
        AND authors='Jacqueline LELONG-FERRAND; Jean-Marie ARNAUDIÈS' AND publisher='Dunod' AND lower(title) IN ('cours de mathématiques : tome 2 : analyse','cours de mathématiques, tome 2 : analyse')
        AND isbn IS NULL AND edition_label IS NOT DISTINCT FROM CASE WHEN book_id=3037 THEN '4e édition' END) IS DISTINCT FROM ARRAY[1993,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=1977 WHERE book_id=3037;
DELETE FROM book_record WHERE book_id IN (2789);
\ir ../diagnostics/verify_213_lelong.sql
