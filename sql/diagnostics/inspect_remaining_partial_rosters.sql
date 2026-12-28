BEGIN READ ONLY;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,r.additional_authors,r.unresolved_authors,i.raw_data,ib.source_filename
FROM book b JOIN book_record r USING(book_id) JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
WHERE b.book_id IN (136,137,256,609,610,1099,1361,1729) OR b.title ~* 'math[ée]matiques L2|math L2'
ORDER BY b.book_id,i.import_row_id;
SELECT author_id,first_name,last_name,suffix FROM authors WHERE last_name ~* 'Benoist|Boualem|Brouzet|Cabot|Chabanol|Féjoz|Lazzarini|Mansuy|Mesnager|Pennequin|Yger|Zarrabi|Moulin|Marco|Thieullen|Weil' ORDER BY last_name,first_name;
ROLLBACK;
