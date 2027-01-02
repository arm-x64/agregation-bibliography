\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE expected_metadata_386 (
 book_id bigint PRIMARY KEY, title text, subtitle text, authors text, publisher text, publication_year integer,
 edition_label text, volume text, isbn text, subject text, proposed_isbn text, proposed_publication_year integer,
 proposed_edition_label text, evidence text
);
\copy expected_metadata_386 FROM 'data/review/editions-386.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
CREATE TEMP TABLE held_subjects_337 (
 book_id bigint PRIMARY KEY, title text, authors text, publisher text, publication_year integer,
 edition_label text, volume text, isbn text, decision text, category text, reason text, next_step text, evidence text, original_citations text
);
\copy held_subjects_337 FROM 'data/review/domaines-337-hold.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
DO $$
BEGIN
 IF (SELECT count(*) FROM expected_metadata_386) <> 103
 OR (SELECT count(*) FROM public.book) <> 2320
 OR (SELECT count(*) FROM public.book WHERE isbn IS NULL) <> 1525
 OR (SELECT count(*) FROM public.book WHERE publication_year IS NULL) <> 1238
 OR (SELECT count(*) FROM public.book WHERE edition_label IS NULL) <> 1935
 OR (SELECT count(*) FROM public.book WHERE subject IS NULL) <> 64
 OR (SELECT count(*) FROM held_subjects_337) <> 64
 OR EXISTS (SELECT book_id FROM held_subjects_337 EXCEPT SELECT book_id FROM public.book WHERE subject IS NULL)
 OR EXISTS (SELECT book_id FROM public.book WHERE subject IS NULL EXCEPT SELECT book_id FROM held_subjects_337)
 OR EXISTS (SELECT book_id,proposed_isbn,proposed_publication_year,proposed_edition_label
            FROM expected_metadata_386 EXCEPT SELECT book_id,isbn,publication_year,edition_label FROM public.book)
 OR EXISTS (SELECT book_id,publisher FROM expected_metadata_386 EXCEPT SELECT book_id,publisher FROM public.book)
 OR (SELECT count(*) FROM public.book_source) <> 3221
 THEN RAISE EXCEPTION '386 metadata: unexpected catalogue'; END IF;
END $$;
SELECT book_id,proposed_isbn,proposed_publication_year,proposed_edition_label FROM expected_metadata_386 ORDER BY book_id;
ROLLBACK;
