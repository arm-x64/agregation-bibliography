BEGIN READ ONLY;
SELECT b.book_id, to_jsonb(b),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=b.book_id),
 (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE h.book_id=b.book_id),
 (SELECT jsonb_agg(jsonb_build_array(s.import_row_id,i.raw_data) ORDER BY s.import_row_id)
  FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id=b.book_id)
FROM book b
WHERE title ILIKE '%histoires hédonistes%' OR book_id IN (546,547,548,549,1102,1114,1115,2235)
 OR regexp_replace(coalesce(isbn,''),'[^0-9X]','','g') IN ('9782916352435','2916352430')
ORDER BY b.book_id;
ROLLBACK;
