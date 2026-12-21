DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2570)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2570 AND survivor_book_id=487)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=487 AND publication_year=1976 AND authors='Nikolaï BAKHVALOV')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=487)
 IS DISTINCT FROM ARRAY['2fc858e1-34c9-4b97-adb4-a860638f5023','ec122531-8ea6-4b14-b60c-494e6fafb9eb']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=487) IS DISTINCT FROM ARRAY[2]
 OR (SELECT count(*) FROM book_record)<>2366 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Bakhvalov verification failed'; END IF;
END $$;
