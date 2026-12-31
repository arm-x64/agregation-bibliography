SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,r.additional_authors,r.unresolved_authors FROM book b JOIN book_record r USING(book_id) WHERE b.book_id IN (2103,2117) OR b.book_id BETWEEN 2129 AND 2170 ORDER BY b.book_id;
SELECT * FROM authors WHERE last_name ~* '^(MANN|LUDWIG|LARROCHE|CHADY|LOEB)$' ORDER BY last_name,first_name;
SELECT book_id,array_agg(import_row_id ORDER BY import_row_id) AS source_ids FROM book_source WHERE book_id IN (2103,2117) OR book_id BETWEEN 2129 AND 2170 GROUP BY book_id ORDER BY book_id;
