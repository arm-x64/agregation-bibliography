DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2322 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2587))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2587) AND survivor_book_id=1030)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1030 AND title='Mathematical Statistics: Basic Ideas and Selected Topics' AND publication_year=1977 AND authors='Peter J. BICKEL; Kjell A. DOKSUM' AND publisher='Prentice Hall' AND isbn IS NULL AND edition_label='1re édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id DESC) FROM book_source WHERE book_id=1030)
 IS DISTINCT FROM ARRAY['bee654f4-842c-4feb-bc7b-b88dda5833f8','a93d288b-b9a1-4d2e-ac20-591d50415045']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1030 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Bickel et Doksum mismatch'; END IF;
END $$;
