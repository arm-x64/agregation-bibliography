BEGIN READ ONLY;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,ib.source_filename,i.raw_data FROM book b JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id) WHERE b.book_id IN (79,1224,172,924,2401,341,1728,1944,2387,1542) ORDER BY b.book_id,s.import_row_id;
SELECT ba.book_id,ba.position,a.author_id,a.first_name,a.last_name,a.suffix FROM book_author ba JOIN authors a USING(author_id) WHERE ba.book_id IN (79,1224,172,924,2401,341,1728,1944,2387) ORDER BY ba.book_id,ba.position;
ROLLBACK;
