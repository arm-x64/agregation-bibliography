DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2691)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2691 AND survivor_book_id=659)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=659 AND publication_year=2001 AND authors='Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS' AND isbn IS NULL AND edition_label='1re édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=659)
 IS DISTINCT FROM ARRAY['4a5a6cd6-dbc6-4fc2-9aad-506f0f43ee02','76b42a2c-400c-4f29-8d04-d13e000536b4']::uuid[]
 OR NOT EXISTS(SELECT FROM book WHERE book_id=3018 AND publication_year=2007 AND edition_label IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=3018)
 IS DISTINCT FROM ARRAY['421e47b7-7a3d-43a7-bae3-c66b6a9c5af9','4f6717f8-f995-4d81-bb75-ed55006b85c9','a6f5720c-4efa-446b-beca-e22e5917bbd6']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=659) IS DISTINCT FROM ARRAY[7]
 OR (SELECT count(*) FROM book_record)<>2347 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Algebre 1 verification failed'; END IF;
END $$;
