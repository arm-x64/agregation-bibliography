SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn FROM book b JOIN book_author a USING(book_id) WHERE a.author_id=565 ORDER BY b.book_id;
SELECT book_id,author_id,position FROM book_author WHERE author_id=565 ORDER BY book_id;
