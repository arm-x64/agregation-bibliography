DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2659)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2659 AND survivor_book_id=617)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=617 AND publication_year=1967 AND authors='Jean DIEUDONNÉ' AND isbn IS NULL AND edition_label='3e édition revue et corrigée')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=617)
 IS DISTINCT FROM ARRAY['0dfd500f-47ce-45fa-9f26-a86cbeebac3f','5533ef98-fa58-4ea6-bc26-c200ce3ce0f6']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=617) IS DISTINCT FROM ARRAY[1]
 OR (SELECT count(*) FROM book_record)<>2349 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Dieudonne verification failed'; END IF;
END $$;
