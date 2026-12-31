DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2334 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2836))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2836) AND survivor_book_id=828)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=828 AND title='Bases mathématiques du calcul des probabilités' AND publication_year=1970 AND authors='Jacques NEVEU' AND publisher='Masson' AND isbn IS NULL AND edition_label='2e édition revue et corrigée')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id DESC) FROM book_source WHERE book_id=828)
 IS DISTINCT FROM ARRAY['cff23dee-0879-4e60-beaf-0020b182e020','66559256-8ffc-4873-a375-35fa9a86b2e9']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=828 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Neveu mismatch'; END IF;
END $$;
