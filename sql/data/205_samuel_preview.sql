BEGIN;
SELECT book_id,authors,title,publisher,isbn,publication_year,edition_label,import_row_id,copies FROM book JOIN book_source USING(book_id) LEFT JOIN book_availability USING(book_id) WHERE book_id IN (1067,2496,2875);
\ir 205_samuel.inc
ROLLBACK;
