SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn,notes
FROM book WHERE book_id IN (450,962,452,2535,453,2536,2994,485,2563,512,2586,715,1014,883,1020,501,965,517,1603,2410,519,3001)
ORDER BY book_id;
SELECT s.book_id, r.raw_data AS original_citation
FROM book_source s JOIN import_row r USING(import_row_id)
WHERE s.book_id IN (450,962,452,2535,485,2563,512,2586)
ORDER BY s.book_id,s.import_row_id;
