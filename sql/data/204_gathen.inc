\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[1049,1108]::bigint[] AS ids, 2321 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Gathen et Gerhard 2003, décision utilisateur, option A.' AS reason,
       ARRAY['9d85c2fa-4508-44a7-bc65-ab2d1d9e1758','fb95a59d-be8d-4d78-9692-7a981cb8e045','00fe46d9-0763-495e-b9a2-661d8df02433','665a226a-3d7a-49c0-8f1b-819a37130ba0']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1049,1108)
        AND authors='Joachim VON ZUR GATHEN; Jürgen GERHARD' AND publisher='Cambridge University Press' AND lower(title)='modern computer algebra'
        AND isbn IS NULL AND edition_label IS NOT DISTINCT FROM CASE WHEN book_id=1108 THEN '2nd edition' END) IS DISTINCT FROM ARRAY[NULL,2003]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET publication_year=2003, edition_label='2nd edition' WHERE book_id=1049;
DELETE FROM book_record WHERE book_id IN (1108);
\ir ../diagnostics/verify_204_gathen.sql
