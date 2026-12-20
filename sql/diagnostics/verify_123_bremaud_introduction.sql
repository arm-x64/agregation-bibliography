DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2599)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2599 AND survivor_book_id=537)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=537 AND authors='Pierre BRÉMAUD'
  AND publisher='Springer' AND publication_year=1984 AND isbn='9783540136125')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=537)
  IS DISTINCT FROM ARRAY['9078a171-de76-406f-b9a5-9a50b596cc6d','c886426b-f078-42ae-acc8-be2bdb61fb1e']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=537) IS DISTINCT FROM 1::bigint
 OR (SELECT count(*) FROM book_record)<>2389
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 123_bremaud_introduction'; END IF;
END $$;
