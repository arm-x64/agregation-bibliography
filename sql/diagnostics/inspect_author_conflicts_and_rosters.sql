BEGIN READ ONLY;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,i.raw_data,ib.source_filename
FROM book b JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
WHERE b.book_id IN (1325,1344,1458,2205,2040,3149,2428,2354,1985,1096,1097,1098) ORDER BY b.book_id,i.import_row_id;
SELECT a.author_id,a.first_name,a.last_name,a.suffix,ba.book_id,b.title,ba.position
FROM authors a JOIN book_author ba USING(author_id) JOIN book b USING(book_id)
WHERE a.last_name ~* 'Toulouse|Pommellet|Rouvière|Ruget|Hauchecorne|Escofier|Boumaza|Collas|Collion|Dellinger|Faget|Lazzarini|Schaffhauser|Marco|Szpirglas|Arnault|Bailly-Maître|Benjamin|du Bois|Ducos|Galateau|Lombardi|Poirier|Quitté|Rebout|Romagny|Roques'
ORDER BY a.last_name,a.first_name,ba.book_id;
ROLLBACK;
