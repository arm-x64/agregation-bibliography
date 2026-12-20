BEGIN READ ONLY;
SELECT json_build_array(s.book_id,b.source_filename,i.source_row_number,i.import_row_id,i.raw_data)
FROM book_source s JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id)
ORDER BY s.book_id,i.import_row_id;
ROLLBACK;
