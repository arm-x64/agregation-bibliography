BEGIN READ ONLY;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,ib.source_filename,i.raw_data FROM book b JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id) WHERE b.book_id IN (924,2401,2512,3007) ORDER BY b.book_id,s.import_row_id;
SELECT a.author_id,a.first_name,a.last_name,a.suffix,b.book_id,b.position FROM authors a LEFT JOIN book_author b USING(author_id) WHERE a.last_name IN ('VIENNE','BRÉZIS','BREZIS','ANTONINI','BORGNAT','CHÂTEAU','LEBEAU','TEYTAUD') ORDER BY a.author_id,b.book_id;
SELECT book_id,title,isbn FROM book WHERE regexp_replace(coalesce(isbn,''),'[[:space:]-]','','g') IN ('9782100510320','2100510320','2100510328','9782100493364','2100493361');
ROLLBACK;
