SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn,additional_authors,unresolved_authors FROM book WHERE book_id IN (1874,1901,1964,2028,2059,2060,2066,2068,2069,2070,2071,2072,2941) ORDER BY book_id;
SELECT * FROM authors WHERE last_name ~* '^(LIGIER|LAZARD|T[EÉ]MAM|LEFEBVRE)$' ORDER BY last_name,first_name;
SELECT ba.*,a.first_name,a.last_name FROM book_author ba JOIN authors a USING(author_id) WHERE book_id IN (779,1874,1901) ORDER BY book_id,position;
SELECT book_id,title,isbn FROM book_record WHERE regexp_replace(isbn,'[[:space:]-]','','g') IN ('2869110456','9782869110458');
