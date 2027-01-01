BEGIN;
CREATE TEMP TABLE subjects_331_review (
 book_id bigint, title text, subtitle text, authors text, publisher text, publication_year integer,
 edition_label text, volume text, isbn text, subject text, proposed_subject text, evidence text
);
\copy subjects_331_review FROM 'data/review/domaines-331.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
-- All values except the reviewed subjects must be identical.
SELECT CASE WHEN book_id IN (SELECT book_id FROM subjects_331_review)
            THEN to_jsonb(b)-'subject' ELSE to_jsonb(b) END
FROM public.book b ORDER BY book_id;
ROLLBACK;
