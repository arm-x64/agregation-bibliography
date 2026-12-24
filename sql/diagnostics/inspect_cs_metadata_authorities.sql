BEGIN READ ONLY;
SELECT a.author_id,a.first_name,a.last_name,a.suffix,b.book_id,b.position FROM authors a LEFT JOIN book_author b USING(author_id) WHERE a.last_name ~* '^(OTTO|PAPADIMITRIOU|VAZIRANI|KLEINBERG|TARDOS|TÁRDOS)$' ORDER BY a.author_id,b.book_id;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,ib.source_filename FROM book b JOIN book_source bs USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id) WHERE b.book_id IN (181,182,184,187,188,189,190,191,192,194,195,196,197,200,201,202,205,206,207,208,209,211,212,213,216,217,218) ORDER BY b.book_id,bs.import_row_id;
ROLLBACK;
