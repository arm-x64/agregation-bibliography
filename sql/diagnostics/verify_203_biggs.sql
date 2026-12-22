DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2321 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2589))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2589) AND survivor_book_id=1031)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1031 AND lower(title)='discrete mathematics' AND publication_year=2002 AND authors='Norman L. BIGGS' AND publisher='Oxford Science Publications' AND isbn IS NULL AND edition_label='2e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id DESC) FROM book_source WHERE book_id=1031)
 IS DISTINCT FROM ARRAY['bee654f4-842c-4feb-bc7b-b88dda5833f8','7b077db9-9f74-4a3c-bf6c-858f78b6b43f']::uuid[]
 OR NOT EXISTS(SELECT FROM book_source WHERE book_id=1030 AND import_row_id='bee654f4-842c-4feb-bc7b-b88dda5833f8')
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1031 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Biggs mismatch'; END IF;
END $$;
