BEGIN READ ONLY;
SELECT a.author_id,a.first_name,a.last_name,a.suffix,b.book_id,b.position FROM authors a LEFT JOIN book_author b USING(author_id) WHERE a.last_name ~* '^(ROSEN|PASCHOS|ROBERT|SHAPIRO|RAFFINOT)$' ORDER BY a.author_id,b.book_id;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn,volume FROM book WHERE book_id IN (188,206,207,208,209,211,212,213,216,218,223,224,225,226,229,230,231) OR title ~* 'number theory in function fields|optimisation combinatoire' ORDER BY book_id;
SELECT * FROM book_record WHERE book_id IN (211,213);
SELECT column_name,data_type FROM information_schema.columns WHERE table_name='book_author' ORDER BY ordinal_position;
ROLLBACK;
