SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,b.volume,b.subtitle,b.notes
FROM book b WHERE b.book_id IN (:merge_inspect_ids):merge_inspect_extra ORDER BY b.book_id;
SELECT * FROM book_author WHERE book_id IN (:merge_inspect_ids) ORDER BY book_id,position;
SELECT s.book_id,count(*) AS sources FROM book_source s WHERE s.book_id IN (:merge_inspect_ids) GROUP BY s.book_id ORDER BY s.book_id;
SELECT count(*) AS shared_sources FROM book_source a JOIN book_source b USING(import_row_id) WHERE a.book_id=:merge_inspect_left AND b.book_id=:merge_inspect_right;
SELECT * FROM book_availability WHERE book_id IN (:merge_inspect_ids) ORDER BY book_id,location_id;
SELECT * FROM dependency WHERE book_id IN (:merge_inspect_ids) OR prerequisite_id IN (:merge_inspect_ids) ORDER BY book_id,prerequisite_id;
