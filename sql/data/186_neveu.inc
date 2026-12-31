\ir lock_edition.inc
CREATE TEMP TABLE edition_choice ON COMMIT DROP AS
SELECT ARRAY[828,2836]::bigint[] AS ids, 2335 AS total, 1 AS holdings, '[]'::jsonb AS empty_credits,
       'Neveu 1970, décision utilisateur, option B.' AS reason,
       ARRAY['cff23dee-0879-4e60-beaf-0020b182e020','66559256-8ffc-4873-a375-35fa9a86b2e9']::uuid[] AS citations,
       (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (828,2836)
        AND authors='Jacques NEVEU' AND publisher='Masson' AND title='Base mathématique du calcul des probabilités'
        AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[] AS mismatch;
\ir attach_edition_sources.inc
UPDATE book_record SET title='Bases mathématiques du calcul des probabilités', publication_year=1970, edition_label='2e édition revue et corrigée' WHERE book_id=828;
DELETE FROM book_record WHERE book_id IN (2836);
\ir ../diagnostics/verify_186_neveu.sql
