BEGIN READ ONLY;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn, r.additional_authors, ib.source_filename,i.raw_data
FROM book b JOIN book_record r USING(book_id) JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
WHERE b.book_id=403;
SELECT author_id,first_name,last_name,suffix FROM authors WHERE last_name IN ('DESCHAMPS','MOULIN','GENTRIC','DELSINNE','LUSSIER','MULLAERT','NICOLAS','NOUGAYRÈDE','NOUGAYREDE','TÊTE','TETE') ORDER BY last_name,first_name;
ROLLBACK;
