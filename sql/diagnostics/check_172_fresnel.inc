DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=1130)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=1130 AND survivor_book_id=667)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=667 AND publication_year=2010 AND authors='Jean FRESNEL' AND subject='Géométrie' AND isbn IS NULL AND edition_label='3e édition revue et augmentée')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=667)
 IS DISTINCT FROM ARRAY['03fc5dc4-9844-48e9-957a-8aab3360f98c','44ad5620-ef76-4705-9858-82872a43de15','9cbb7edb-d764-4d33-a614-434fed45731d','a07b1dbf-0b48-41fd-9dd0-56f6dd96ee8b']::uuid[]
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2696 AND publication_year=1996 AND edition_label IS NULL AND authors='Jean FRESNEL')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=2696)
 IS DISTINCT FROM ARRAY['fca6bc5e-34e4-4bfe-8522-5c733caae2cc']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=667) IS DISTINCT FROM ARRAY[1]
 OR (SELECT count(*) FROM book_record)<>2346 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Fresnel verification failed'; END IF;
END $$;
