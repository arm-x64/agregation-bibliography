\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE expected_subjects_334 (
 book_id bigint, title text, subtitle text, authors text, publisher text, publication_year integer,
 edition_label text, volume text, isbn text, subject text, proposed_subject text, evidence text
);
\copy expected_subjects_334 FROM 'data/review/domaines-334.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
DO $$
BEGIN
 IF (SELECT count(*) FROM expected_subjects_334) <> 162
 OR (SELECT count(*) FROM public.book) <> 2320
 OR (SELECT count(*) FROM public.book WHERE subject IS NULL) <> 350
 OR (SELECT count(*) FROM public.book WHERE subject IS NOT NULL) <> 1970
 OR EXISTS (
   SELECT book_id,proposed_subject FROM expected_subjects_334
   EXCEPT SELECT book_id,subject FROM public.book
 ) OR (SELECT count(*) FROM public.book_source) <> 3221
 THEN RAISE EXCEPTION '334 subjects: unexpected catalogue or classification'; END IF;
END $$;
SELECT subject,count(*) FROM public.book WHERE book_id IN (SELECT book_id FROM expected_subjects_334)
GROUP BY subject ORDER BY subject;
ROLLBACK;
