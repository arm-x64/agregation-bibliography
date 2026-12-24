BEGIN READ ONLY;
SELECT a.author_id,a.first_name,a.last_name,a.suffix,b.book_id,b.position FROM authors a LEFT JOIN book_author b USING(author_id) WHERE a.last_name ~* 'DELSINNE|LUSSIER|MULLAERT|NICOLAS|NOUGAYRÈDE|TÊTE|GENTRIC|ALFONSIN|FAISANT|HENNECART|MARIE-JEANNE' ORDER BY a.author_id,b.book_id;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,ib.source_filename FROM book b JOIN book_source bs USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id) WHERE b.book_id IN (1270,1698,1699,1824,1833,1834,1835,1836,1846,1857,1925,1926,1927,1928,1930,1931,1932,1934,1935,1936) ORDER BY b.book_id,bs.import_row_id;
ROLLBACK;
