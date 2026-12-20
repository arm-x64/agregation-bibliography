SELECT b.book_id,b.title,b.authors,r.unresolved_authors,r.additional_authors,b.publication_year,b.edition_label,b.isbn FROM book b JOIN book_record r USING(book_id) WHERE b.book_id IN (599,1042,1043,3037,364) OR b.isbn IN ('9782040165017','2040165010') OR (b.authors ILIKE '%FRAYSSE%' AND b.title ILIKE '%analyse%') ORDER BY b.book_id;
SELECT author_id,first_name,last_name,suffix FROM authors WHERE last_name IN ('DEBREIL','EIDEN','MNEIMNÉ','NGUYEN','DELCOURT','ARNAUDIÈS','FRAYSSE') ORDER BY last_name,first_name;
SELECT a.* FROM book_author a WHERE book_id IN (599,1042,1043,3037) ORDER BY book_id,position;
SELECT s.*,c.source_filename,c.source_row_number FROM book_source s JOIN import_book_candidate c USING(import_row_id) WHERE s.book_id IN (1042,1043,3037) ORDER BY s.book_id,c.source_filename,c.source_row_number;
SELECT * FROM book_availability WHERE book_id IN (1042,1043,3037) ORDER BY book_id,location_id;
SELECT * FROM dependency WHERE book_id IN (1042,1043,3037) OR prerequisite_id IN (1042,1043,3037);
SELECT (SELECT count(*) FROM book_record) AS books,(SELECT count(*) FROM import_row) AS raw,(SELECT count(*) FROM book_source) AS links,(SELECT count(*) FROM book_availability) AS holdings,(SELECT count(*) FROM authors) AS people;
