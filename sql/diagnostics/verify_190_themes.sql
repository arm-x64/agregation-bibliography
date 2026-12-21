DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2331 OR EXISTS(SELECT FROM book_record WHERE book_id=885)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=885 AND survivor_book_id=2490)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2490 AND publication_year=1999 AND edition_label='1re édition'
 AND authors='Jean-Étienne ROMBALDI' AND notes LIKE '%885%fusionnée%' AND isbn IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=2490)
 IS DISTINCT FROM ARRAY['0437ddb9-beaa-4365-9e2c-345ac3ceac35','08742a57-bd7d-4793-80e1-f9a40af24405','7ebc9da1-79ae-40e3-aa3c-01ceee9aeb84','d9fc6db5-168e-43d1-b808-a4e93bbe9d2d','fd8a8a42-793a-4b5e-8e06-0adb68bfbd6e']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=2490 AND copies=2 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Themes mismatch'; END IF;
END $$;
