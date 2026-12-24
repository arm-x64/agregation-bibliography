BEGIN READ ONLY;
SELECT a.author_id,a.first_name,a.last_name,a.suffix,b.book_id,b.position FROM authors a LEFT JOIN book_author b USING(author_id) WHERE a.last_name ~* '^(RAMIS|WARUSFEL|PEITGEN|JÜRGENS|JURGENS|SAUPE)$' ORDER BY a.author_id,b.book_id;
SELECT book_id,author_id,position FROM book_author WHERE book_id IN (1301,1700,1805) ORDER BY book_id,position;
SELECT b.book_id,b.title,b.publisher,b.authors,s.import_row_id,i.raw_data FROM book b JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) WHERE b.book_id IN (1301,1700,1805) ORDER BY b.book_id,s.import_row_id;
ROLLBACK;
