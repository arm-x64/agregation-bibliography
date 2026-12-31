DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2333 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2839))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2839) AND survivor_book_id=833)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=833 AND title='Differential Geometry and Its Applications' AND publication_year=1997 AND authors='John OPREA' AND lower(publisher)='prentice hall' AND isbn IS NULL AND edition_label='1re édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id DESC) FROM book_source WHERE book_id=833)
 IS DISTINCT FROM ARRAY['f8916ab6-90c6-4e33-8a83-8c3333e55f74','52c5ee35-2265-4838-b6a2-a5334292eb2f']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=833 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Oprea mismatch'; END IF;
END $$;
