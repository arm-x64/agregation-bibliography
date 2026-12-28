SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,r.additional_authors,r.unresolved_authors FROM book b JOIN book_record r USING(book_id) WHERE b.book_id IN (1838,1874);
SELECT * FROM authors WHERE last_name ~* '^(LAZARD|MOTWANI|HOPCROFT|ULLMAN|ZANELLA|LIGIER)$' ORDER BY last_name,first_name;
SELECT ba.*,a.first_name,a.last_name FROM book_author ba JOIN authors a USING(author_id) WHERE book_id IN (1838,1874) ORDER BY book_id,position;
SELECT s.book_id,s.import_row_id,i.raw_data FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id IN (1838,1874) ORDER BY s.book_id,s.import_row_id;
