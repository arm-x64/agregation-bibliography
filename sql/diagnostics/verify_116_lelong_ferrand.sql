DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2786)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2786 AND survivor_book_id=776)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=776 AND authors='Jacqueline LELONG-FERRAND'
  AND publication_year=1963 AND isbn='9782225539886')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=776)
  IS DISTINCT FROM ARRAY['8fd2ff95-53aa-4e55-90e1-3a08778b4d2f','9d5bda5f-6f8e-4820-aaa3-1b39e422fad6']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=776) IS DISTINCT FROM 3::bigint
 OR (SELECT count(*) FROM book_record)<>2396
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 116_lelong_ferrand'; END IF;
END $$;
