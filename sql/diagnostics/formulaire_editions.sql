SELECT b.*, c.source_filename, c.source_row_number, c.original_data,
       (SELECT count(*) FROM book_availability a WHERE a.book_id=b.book_id) AS holdings
FROM book b LEFT JOIN book_source s USING (book_id)
LEFT JOIN import_book_candidate c USING (import_row_id)
WHERE b.title ~* 'formulaire de maths' OR b.isbn IN ('9782807341425','2807339883');
