LOCK TABLE book_record, book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
\ir ../diagnostics/check_168_foissy.inc
DO $$
DECLARE fleury bigint;
BEGIN
 SELECT author_id INTO STRICT fleury FROM authors WHERE first_name='Odile' AND last_name='FLEURY';
 IF (SELECT count(*) FROM book WHERE book_id IN (656,982) AND publication_year IS NULL AND edition_label IS NULL
 AND authors='Loïc FOISSY; Alain NINET')<>2 THEN RAISE EXCEPTION 'Unexpected initial credits or dates'; END IF;
 UPDATE book_record SET publication_year=CASE book_id WHEN 656 THEN 2017 ELSE 2023 END,
 edition_label=CASE book_id WHEN 656 THEN '1re édition' ELSE '2e édition' END WHERE book_id IN (656,982);
 -- Follow the credit order already used by the 2023 record 1006.
 UPDATE book_author SET position=3 WHERE book_id=982 AND position=2 AND author_id=695;
 INSERT INTO book_author(book_id,author_id,position) VALUES(982,fleury,2);
END $$;
\ir ../diagnostics/verify_168_foissy.sql
