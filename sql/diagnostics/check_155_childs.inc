DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2358 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 OR (SELECT count(*) FROM book WHERE book_id IN (575,2620)
 AND title='A concrete introduction to Higher Algebra' AND authors='Lindsay N. CHILDS'
 AND publisher=CASE book_id WHEN 575 THEN 'Springer Verlag' ELSE 'Springer-Verlag' END
 AND isbn IS NULL AND edition_label IS NULL)<>2
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (575,2620))
 IS DISTINCT FROM ARRAY['2ffd4e42-c99a-4aa7-9d6f-68601ba7657e','14463bd1-faac-4146-8bfa-f2ec28ec0601']::uuid[]
 OR (SELECT array_agg(book_id::int ORDER BY book_id) FROM book_availability WHERE book_id IN (575,2620)) IS DISTINCT FROM ARRAY[575]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=575 AND copies=2 AND location_id=1)
 THEN RAISE EXCEPTION 'Childs catalog or sources changed'; END IF;
END $$;
SELECT book_id,publication_year FROM book WHERE book_id IN (575,2620) ORDER BY book_id;
