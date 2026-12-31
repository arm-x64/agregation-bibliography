BEGIN READ ONLY;
SELECT a.author_id,a.first_name,a.last_name,a.suffix,b.book_id,b.position FROM authors a LEFT JOIN book_author b USING(author_id) WHERE a.last_name ~* '^(ANSEL|DUCEL|SZPIRGLAS)$' ORDER BY a.author_id,b.book_id;
SELECT book_id,author_id,position FROM book_author WHERE book_id IN (373,421,1640,1777,1985) ORDER BY book_id,position;
SELECT b.book_id,b.title,b.publisher,b.authors,s.import_row_id,i.raw_data FROM book b JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) WHERE b.book_id IN (518,1031,488,605,691,692,693,694,695,696) ORDER BY b.book_id,s.import_row_id;
ROLLBACK;
