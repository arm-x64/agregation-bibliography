\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[833,2839]::bigint[] AS ids, 2334 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Oprea 1997, décision utilisateur, option A.' AS reason,
       ARRAY['f8916ab6-90c6-4e33-8a83-8c3333e55f74','52c5ee35-2265-4838-b6a2-a5334292eb2f']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (833,2839)
        AND authors='John OPREA' AND lower(publisher)='prentice hall' AND lower(title)='differential geometry'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET title='Differential Geometry and Its Applications', publication_year=1997, edition_label='1re édition' WHERE book_id=833;
DELETE FROM book_record WHERE book_id IN (2839);
\ir ../diagnostics/verify_187_oprea.sql
