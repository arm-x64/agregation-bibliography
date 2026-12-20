-- After 14_credits08.sql. Never promote unverified candidates to book_author.
\set ON_ERROR_STOP on
BEGIN;
LOCK TABLE book_record, authors, book_author IN SHARE MODE;
CREATE TABLE authority_checks (
 book_id bigint PRIMARY KEY REFERENCES credit_review_08(book_id),
 candidate text, evidence text NOT NULL, url text NOT NULL CHECK(url LIKE 'https://%')
);
\copy authority_checks FROM 'data/review/authors/authority_checks.tsv' WITH (FORMAT csv, DELIMITER E'\t', NULL '?', QUOTE E'\x01')
COMMENT ON TABLE authority_checks IS 'Research leads only. No verified identities.';
DO $$
BEGIN
 IF (SELECT count(*) FROM authority_checks)<>8
 OR EXISTS(SELECT FROM authority_checks a JOIN credit_review_08 r USING(book_id)
           LEFT JOIN book_record b USING(book_id)
           WHERE b.unresolved_authors IS DISTINCT FROM r.original_credit
           OR (r.candidate IS NOT NULL AND a.candidate IS DISTINCT FROM r.candidate))
 OR (SELECT count(*) FROM book WHERE book_id IN (645,2678)
     AND authors='Xavier FAIRBANK; C. BEEF' AND publisher='Ellipses')<>2
 THEN RAISE EXCEPTION 'Recheck the source credits'; END IF;
END $$;
-- Group only the reviewed POX pair. Keep every other question separate.
CREATE VIEW open_authority_questions AS
SELECT CASE WHEN b.book_id=2678 THEN 645 ELSE b.book_id END AS question_id,
 b.book_id,b.title,b.authors AS displayed_credit,br.unresolved_authors,
 a.candidate AS unverified_candidate,a.evidence,a.url,r.url AS previous_url
FROM authority_checks a JOIN credit_review_08 r USING(book_id)
JOIN book_record br USING(book_id) JOIN book b USING(book_id)
WHERE br.unresolved_authors=r.original_credit;
SELECT count(*) AS credits,count(DISTINCT question_id) AS questions,
 count(unverified_candidate) AS leads FROM open_authority_questions;
COMMIT;
