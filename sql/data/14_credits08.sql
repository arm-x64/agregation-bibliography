-- After 13_credits11.sql, from the repository root. Evidence only.
\set ON_ERROR_STOP on
BEGIN;
LOCK TABLE book_record, book_author, authors IN SHARE MODE;
CREATE TABLE credit_review_08 (
 book_id bigint PRIMARY KEY, candidate text NOT NULL,
 reason text NOT NULL, url text NOT NULL
);
\copy credit_review_08 FROM 'data/review/authors/credits08.tsv' WITH (FORMAT csv, DELIMITER E'\t', QUOTE E'\x01')
ALTER TABLE credit_review_08 ALTER COLUMN candidate DROP NOT NULL;
UPDATE credit_review_08 SET candidate=NULL WHERE candidate='?';
ALTER TABLE credit_review_08 ADD COLUMN original_credit text;
UPDATE credit_review_08 r SET original_credit=b.unresolved_authors
 FROM book_record b WHERE r.book_id=b.book_id;
ALTER TABLE credit_review_08 ALTER COLUMN original_credit SET NOT NULL;
COMMENT ON COLUMN credit_review_08.candidate IS 'Unverified research lead only. Never use as an author link.';
DO $$
BEGIN
 IF (SELECT count(*) FROM credit_review_08)<>8
 OR EXISTS(SELECT book_id FROM book_record WHERE unresolved_authors IS NOT NULL
           EXCEPT SELECT book_id FROM credit_review_08)
 OR EXISTS(SELECT FROM credit_review_08 r JOIN book_record b USING(book_id)
   JOIN credit_review_11 prev USING(book_id)
   WHERE r.original_credit<>prev.original_credit OR prev.decision<>'?')
 OR (SELECT count(*) FROM book WHERE book_id IN (645,2678)
    AND authors='Xavier FAIRBANK; C. BEEF' AND publisher='Ellipses')<>2
 THEN RAISE EXCEPTION 'Check review against the current catalog'; END IF;
END $$;
COMMIT;
