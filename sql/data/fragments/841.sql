-- 2026 jury report p179. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 841 AS fragment, 1059 AS dest, 336 AS line, 335 AS neighbor, 3 AS qty,
 'Cassini PETROVŠEK M.' AS spill, 'PERRIN-RIOU B.' AS credit, 'Algèbre, arithmétique et MAPLE' AS title;
\ir repair.inc
-- Jury p179 and https://www2.math.upenn.edu/~wilf/AeqB.html
DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM book WHERE book_id=842 AND title='A=B'
 AND authors='Herbert S. WILF; Doron ZEILBERGER' AND publisher='A.K. Peters')
 THEN RAISE EXCEPTION 'Check A=B'; END IF;
 INSERT INTO book_source SELECT 842,import_row_id FROM book_source
 WHERE book_id=1059 AND import_row_id IN (SELECT import_row_id FROM import_book_candidate
 WHERE source_row_number=336 AND source_filename='agreg.org__data__uploads__rapports__rapport_2026.csv');
 IF NOT FOUND THEN RAISE EXCEPTION 'Check split source'; END IF;
 INSERT INTO links_before SELECT 842,import_row_id FROM links_before WHERE book_id=1059
 AND import_row_id IN (SELECT import_row_id FROM import_book_candidate WHERE source_row_number=336
 AND source_filename='agreg.org__data__uploads__rapports__rapport_2026.csv');
 UPDATE book_author SET position=3 WHERE book_id=842 AND position=2;
 UPDATE book_author SET position=2 WHERE book_id=842 AND position=1;
 INSERT INTO authors(first_name,last_name) VALUES('Marko','PETROVŠEK');
 INSERT INTO book_author(book_id,author_id,position) SELECT 842,author_id,1 FROM authors
 WHERE first_name='Marko' AND last_name='PETROVŠEK';
 IF (SELECT authors FROM book WHERE book_id=842) IS DISTINCT FROM 'Marko PETROVŠEK; Herbert S. WILF; Doron ZEILBERGER'
 THEN RAISE EXCEPTION 'Check A=B credit'; END IF;
END $$;
\ir check.inc
