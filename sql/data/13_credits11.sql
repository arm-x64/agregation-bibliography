-- Run once from the repository root after 12_credits17.sql.
\set ON_ERROR_STOP on
BEGIN;
SET LOCAL lock_timeout='5s';
LOCK TABLE book_record,authors,book_author IN SHARE ROW EXCLUSIVE MODE;
CREATE TABLE credit_review_11 (
 book_id bigint PRIMARY KEY, decision text NOT NULL, reason text NOT NULL, url text NOT NULL
);
\copy credit_review_11 FROM 'data/review/authors/credits11.tsv' WITH (FORMAT csv, DELIMITER E'\t', QUOTE E'\x01')
ALTER TABLE credit_review_11 ADD COLUMN original_credit text;
UPDATE credit_review_11 r SET original_credit=b.unresolved_authors
 FROM book_record b WHERE r.book_id=b.book_id;
ALTER TABLE credit_review_11 ALTER COLUMN original_credit SET NOT NULL;
ALTER TABLE book_record ADD COLUMN reference_group text
 CHECK(reference_group IN ('series','publisher group'));
DO $$
DECLARE aid bigint;
BEGIN
 IF (SELECT count(*) FROM credit_review_11)<>11
 OR EXISTS(SELECT book_id FROM book_record WHERE unresolved_authors IS NOT NULL
           EXCEPT SELECT book_id FROM credit_review_11)
 OR (SELECT count(*) FROM credit_review_11 WHERE decision='?')<>8
 OR EXISTS(SELECT FROM book_author WHERE book_id IN (1335,2090,2141))
 THEN RAISE EXCEPTION 'Review queue changed'; END IF;

 UPDATE book_record b SET reference_group=r.decision,unresolved_authors=NULL,
 publisher=CASE WHEN b.book_id=2090 THEN 'Bréal' ELSE b.publisher END
 FROM credit_review_11 r WHERE b.book_id=r.book_id AND b.publisher IS NULL
 AND (b.book_id,b.title,b.unresolved_authors,r.decision) IN
 ((1335,'Autres ouvrages de la collection (L1, L2, L3 Analyse)','Auteurs divers','series'),
  (2090,'Exercices de mathématiques','Bréal','publisher group'));
 IF (SELECT count(*) FROM book_record WHERE reference_group IS NOT NULL)<>2
 THEN RAISE EXCEPTION 'Grouped references changed'; END IF;

 IF NOT EXISTS(SELECT FROM book_record JOIN credit_review_11 USING(book_id)
 WHERE book_id=2141 AND unresolved_authors='Q. G. Mohammad'
 AND title='Le théorème de Kakeya (partie 1 et partie 2)'
 AND decision='Qazi Ghulam MOHAMMAD')
 THEN RAISE EXCEPTION 'Check both Kakeya papers'; END IF;
 aid := (SELECT author_id FROM authors WHERE first_name='Qazi Ghulam' AND last_name='MOHAMMAD' AND suffix IS NULL);
 IF aid IS NULL THEN
  INSERT INTO authors(first_name,last_name,notes) VALUES
  ('Qazi Ghulam','MOHAMMAD','Inferred from Q. G. Mohammad and university affiliation. See credit_review_11, book 2141.')
  RETURNING author_id INTO aid;
 END IF;
 INSERT INTO book_author(book_id,author_id,position) VALUES(2141,aid,1);
 UPDATE book_record SET unresolved_authors=NULL WHERE book_id=2141;
 IF (SELECT authors FROM book WHERE book_id=2141) IS DISTINCT FROM 'Qazi Ghulam MOHAMMAD'
 OR EXISTS(SELECT FROM book WHERE book_id IN (1335,2090) AND authors IS NOT NULL)
 OR EXISTS(SELECT FROM credit_review_11 JOIN book_record USING(book_id)
           WHERE decision='?' AND unresolved_authors IS DISTINCT FROM original_credit)
 THEN RAISE EXCEPTION 'Credit display or remaining queue changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher FROM book WHERE book_id IN (1335,2090,2141);
COMMIT;
