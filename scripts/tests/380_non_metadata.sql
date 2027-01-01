BEGIN;
CREATE TEMP TABLE metadata_342_review (
 book_id bigint PRIMARY KEY, title text, subtitle text, authors text, publisher text, publication_year integer,
 edition_label text, volume text, isbn text, subject text, proposed_isbn text, proposed_publication_year integer,
 proposed_edition_label text, evidence text
);
\copy metadata_342_review FROM 'data/review/editions-380.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
-- Exclude strictly the fields intended to change, for those selected records only.
SELECT CASE WHEN m.book_id IS NULL THEN to_jsonb(b)
            WHEN m.isbn IS DISTINCT FROM m.proposed_isbn THEN to_jsonb(b)-'isbn'
            WHEN m.publication_year IS DISTINCT FROM m.proposed_publication_year THEN to_jsonb(b)-'publication_year'
            WHEN m.edition_label IS DISTINCT FROM m.proposed_edition_label THEN to_jsonb(b)-'edition_label'
            ELSE to_jsonb(b) END
FROM public.book b LEFT JOIN pg_temp.metadata_342_review m USING(book_id) ORDER BY b.book_id;
ROLLBACK;
