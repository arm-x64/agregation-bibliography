BEGIN;
SELECT book_id,authors,title,publisher,isbn,publication_year,edition_label,import_row_id,copies FROM book JOIN book_source USING(book_id) LEFT JOIN book_availability USING(book_id) WHERE book_id IN (3037,2789);
\ir 213_lelong.inc
ROLLBACK;
