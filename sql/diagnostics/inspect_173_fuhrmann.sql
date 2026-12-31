SELECT b.book_id, jsonb_build_array(to_jsonb(b),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=b.book_id),
 (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE h.book_id=b.book_id),
 (SELECT jsonb_agg(jsonb_build_array(s.import_row_id,i.raw_data) ORDER BY s.import_row_id) FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id=b.book_id)) AS snapshot
FROM book b WHERE b.book_id IN (669,2699) ORDER BY b.book_id;
