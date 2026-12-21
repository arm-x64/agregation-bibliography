DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2609)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2609 AND survivor_book_id=553)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=553 AND publication_year=2001 AND authors='Jean-Claude CARREGA' AND isbn='9782705614492' AND edition_label='Nouvelle édition augmentée')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=553)
 IS DISTINCT FROM ARRAY['4323bea6-b674-4351-a70c-befd76ee5f56','618ec1dc-c110-417a-b0b3-76e9d47fa51b']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=553) IS DISTINCT FROM ARRAY[1]
 OR (SELECT count(*) FROM book_record)<>2360 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Carrega verification failed'; END IF;
END $$;
