DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2863)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2863 AND survivor_book_id=1063)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1063 AND authors='François RIDEAU'
  AND publication_year IS NULL AND isbn='9782705658625')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1063)
  IS DISTINCT FROM ARRAY['4033df6d-a672-4680-93a9-29ec7ed02389','88d757cf-19d2-4a91-abc9-75a1fbbc686b','b5296c1a-3fbf-4d11-afb5-026694639431']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=1063) IS DISTINCT FROM 2::bigint
 OR NOT EXISTS(SELECT FROM book_source s JOIN book b USING(book_id)
  WHERE s.import_row_id='b5296c1a-3fbf-4d11-afb5-026694639431'::uuid AND b.authors ILIKE '%REMMERT%')
 OR (SELECT count(*) FROM book_record)<>2398
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 114_rideau'; END IF;
END $$;
