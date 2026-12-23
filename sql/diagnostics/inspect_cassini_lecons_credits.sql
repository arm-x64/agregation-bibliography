BEGIN READ ONLY;
SELECT b.book_id,b.title,b.volume,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,r.additional_authors,r.unresolved_authors,i.raw_data,ib.source_filename
FROM book b JOIN book_record r USING(book_id) JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
WHERE b.book_id IN (571,572,573,574,2614,1729) ORDER BY b.book_id,i.import_row_id;
SELECT a.author_id,a.first_name,a.last_name,a.suffix,ba.book_id,b.title,ba.position
FROM authors a LEFT JOIN book_author ba USING(author_id) LEFT JOIN book b USING(book_id)
WHERE a.last_name ~* 'Habsieger|Bayart|Charpentier|Nikolski|Kahane|Cartier|Arnold|Zagier|Brézis|Brezis|Malgrange|Coates|Meyer|Helson|Colin de Verdière|Pham|Lions'
ORDER BY a.last_name,a.first_name,ba.book_id;
ROLLBACK;
