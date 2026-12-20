SELECT book_id,c.source_filename,c.source_row_number,b.unresolved_authors,b.title,b.publisher
FROM book_record b JOIN book_source USING(book_id) JOIN import_book_candidate c USING(import_row_id)
WHERE b.unresolved_authors IS NOT NULL ORDER BY book_id;
