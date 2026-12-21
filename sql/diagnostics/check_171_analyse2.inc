DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2347 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 OR (SELECT count(*) FROM book WHERE book_id IN (663,3020) AND authors='Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS'
 AND lower(title) LIKE '%oraux x-ens%analyse 2' AND publisher='Cassini')<>2
 OR (SELECT array_agg(import_row_id ORDER BY book_id,import_row_id) FROM book_source WHERE book_id IN (663,3020))
 IS DISTINCT FROM ARRAY['0ad58d61-8153-4f70-b271-041442c11e3c','08b4e269-e412-4a13-b6d6-3ee8206bb869','4fa93534-3a5b-470c-8404-db8d81284f8d','a7a94cec-1850-43f9-b2fa-220f89fb32d2']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=663)<>1
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (663,3020))<>1
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=663 AND copies=4 AND location_id=1)
 THEN RAISE EXCEPTION 'Analyse 2 catalog or sources changed'; END IF;
END $$;
SELECT book_id,publication_year,edition_label FROM book WHERE book_id IN (663,3020) ORDER BY book_id;
