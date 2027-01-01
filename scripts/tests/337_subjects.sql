\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE expected_subjects_337 (
 book_id bigint, title text, subtitle text, authors text, publisher text, publication_year integer,
 edition_label text, volume text, isbn text, subject text, proposed_subject text, evidence text
);
\copy expected_subjects_337 FROM 'data/review/domaines-337.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
CREATE TEMP TABLE held_subjects_337 (
 book_id bigint PRIMARY KEY, title text, authors text, publisher text, publication_year integer,
 edition_label text, volume text, isbn text, decision text, category text, reason text, next_step text, evidence text, original_citations text
);
\copy held_subjects_337 FROM 'data/review/domaines-337-hold.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
DO $$
BEGIN
 IF (SELECT count(*) FROM expected_subjects_337) <> 39
 OR (SELECT count(*) FROM public.book) <> 2320
 OR (SELECT count(*) FROM public.book WHERE subject IS NULL) <> 64
 OR (SELECT count(*) FROM public.book WHERE subject IS NOT NULL) <> 2256
 OR (SELECT count(*) FROM held_subjects_337) <> 64
 OR EXISTS (SELECT book_id FROM held_subjects_337 EXCEPT SELECT book_id FROM public.book WHERE subject IS NULL)
 OR EXISTS (SELECT book_id FROM public.book WHERE subject IS NULL EXCEPT SELECT book_id FROM held_subjects_337)
 OR EXISTS (
   SELECT book_id,proposed_subject FROM expected_subjects_337
   EXCEPT SELECT book_id,subject FROM public.book
 ) OR (SELECT count(*) FROM public.book_source) <> 3221
 THEN RAISE EXCEPTION '337 subjects: unexpected catalogue or classification'; END IF;
END $$;
SELECT subject,count(*) FROM public.book WHERE book_id IN (SELECT book_id FROM expected_subjects_337)
GROUP BY subject ORDER BY subject;
ROLLBACK;
