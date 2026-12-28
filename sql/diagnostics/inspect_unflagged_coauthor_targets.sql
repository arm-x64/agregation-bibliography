BEGIN READ ONLY;
SELECT author_id,first_name,last_name,suffix FROM authors WHERE last_name ~* 'nipkow|wright|fomin|robert|pouyanne' ORDER BY last_name,first_name;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,i.raw_data,ib.source_filename
FROM book b JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
WHERE b.book_id IN (186,1241,1250,1307,955) ORDER BY b.book_id,i.import_row_id;
ROLLBACK;
