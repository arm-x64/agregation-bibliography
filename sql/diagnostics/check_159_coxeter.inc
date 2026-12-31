DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2637)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2637 AND survivor_book_id=595)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=595 AND publication_year=1989 AND authors='Harold Scott MacDonald COXETER' AND isbn IS NULL AND edition_label='2e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=595)
 IS DISTINCT FROM ARRAY['7b23b2eb-da0a-4233-99c4-a7393b7d260a','bed4491c-26c2-4b74-9daf-e175a6f181ea']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=595) IS DISTINCT FROM ARRAY[1]
 OR (SELECT count(*) FROM book_record)<>2355 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Coxeter verification failed'; END IF;
END $$;
