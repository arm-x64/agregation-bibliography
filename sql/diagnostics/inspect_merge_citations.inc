\ir inspect_merge_books.inc
SELECT s.book_id,s.import_row_id,r.raw_data AS original_citation
FROM book_source s JOIN import_row r USING(import_row_id)
WHERE s.book_id IN (:merge_inspect_ids) ORDER BY s.book_id,s.import_row_id;
