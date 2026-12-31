BEGIN READ ONLY;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,i.raw_data,ib.source_filename
FROM book b JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
WHERE b.book_id IN (926,1080,1472,1937,1991,1463,2420,2425,2509,925,2490)
ORDER BY b.book_id,i.import_row_id;
SELECT book_id,title,isbn FROM book WHERE regexp_replace(isbn,'[[:space:]-]','','g') IN ('9782853948234','2853948234','9782842250270','2842250273','9782729818678','2729818677','9782340113725','2340113725','9782807321540','2807321542','9782842916060','2842916069','9782842918392','2842918398','9782100047239','210004723X') ORDER BY book_id;
ROLLBACK;
