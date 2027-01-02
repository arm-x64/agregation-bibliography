BEGIN;
CREATE TEMP TABLE metadata_417_review (
 book_id bigint PRIMARY KEY, title text, subtitle text, authors text, publisher text, publication_year integer,
 edition_label text, volume text, isbn text, subject text, proposed_isbn text, proposed_publication_year integer,
 proposed_edition_label text, evidence text
);
\copy metadata_417_review FROM 'data/review/editions-417.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
-- Exclude strictly the fields intended to change, for those selected records only.
SELECT to_jsonb(b)
 - CASE WHEN m.publication_year IS DISTINCT FROM m.proposed_publication_year THEN ARRAY['publication_year'] ELSE ARRAY[]::text[] END
 - CASE WHEN m.edition_label IS DISTINCT FROM m.proposed_edition_label THEN ARRAY['edition_label'] ELSE ARRAY[]::text[] END
FROM public.book b LEFT JOIN pg_temp.metadata_417_review m USING(book_id) ORDER BY b.book_id;
ROLLBACK;
