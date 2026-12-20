DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2785)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2785 AND survivor_book_id=777)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=777 AND publisher='PUF' AND publication_year=1985 AND isbn='9782130388517')
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=777)
  IS DISTINCT FROM ARRAY[578]::bigint[]
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=777)
  IS DISTINCT FROM ARRAY['2cf016ff-f8b4-4d75-a1f1-1a704f52745a','6270dea9-ca13-4650-b083-123e2e3c5221']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=777) IS DISTINCT FROM 2::bigint
 OR (SELECT count(*) FROM book_record)<>2387
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 125_lelong_fondements'; END IF;
END $$;
