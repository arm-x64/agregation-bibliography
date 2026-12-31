\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[1030,2587]::bigint[] AS ids, 2323 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Bickel et Doksum 1977, décision utilisateur, option A.' AS reason,
       ARRAY['bee654f4-842c-4feb-bc7b-b88dda5833f8','a93d288b-b9a1-4d2e-ac20-591d50415045']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1030,2587)
        AND authors='Peter J. BICKEL; Kjell A. DOKSUM' AND publisher='Prentice Hall' AND lower(title)='mathematical statistics'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET title='Mathematical Statistics: Basic Ideas and Selected Topics', publication_year=1977, edition_label='1re édition' WHERE book_id=1030;
DELETE FROM book_record WHERE book_id IN (2587);
\ir ../diagnostics/verify_202_bickel.sql
