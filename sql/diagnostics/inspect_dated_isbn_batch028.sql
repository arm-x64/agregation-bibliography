BEGIN READ ONLY;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,i.raw_data,ib.source_filename
FROM book b JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
WHERE b.book_id IN (559,563,688,737,804,912,972,1455,1500,1535,3018,3020)
ORDER BY b.book_id,i.import_row_id;
SELECT book_id,title,isbn FROM book WHERE regexp_replace(isbn,'[[:space:]-]','','g') IN ('9781481191043','1481191047','9780132114677','0132114674','9782100750290','2100750291','9780387947617','0387947612','9783211825044','3211825045','9782100535941','2100535943','9782225831096','2225831092','9782842250201','2842250206','9782842251321','2842251326','9782842251413','2842251415','9780801854149','0801854148') ORDER BY book_id;
ROLLBACK;
