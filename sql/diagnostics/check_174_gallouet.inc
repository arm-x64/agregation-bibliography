DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2345 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 OR (SELECT count(*) FROM book WHERE book_id IN (672,3022) AND authors='Thierry GALLOUËT; Raphaèle HERBIN'
 AND lower(title)='mesure, intégration, probabilités' AND publisher='Ellipses')<>2
 OR (SELECT array_agg(import_row_id ORDER BY book_id,import_row_id) FROM book_source WHERE book_id IN (672,3022))
 IS DISTINCT FROM ARRAY['a580b8c8-23c7-40b8-9bd5-62864b68e8e1','6e3b02d6-eda1-4651-afdc-1b44f33db02d','d0782835-b168-4400-83d6-4e9dcb4dfcc4']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=672)<>1
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (672,3022))<>1
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=672 AND copies=3 AND location_id=1)
 THEN RAISE EXCEPTION 'Gallouet catalog or sources changed'; END IF;
END $$;
SELECT book_id,publication_year,edition_label FROM book WHERE book_id IN (672,3022) ORDER BY book_id;
