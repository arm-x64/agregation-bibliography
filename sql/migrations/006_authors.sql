-- Run with psql from the repository root on the reviewed snapshot.
\set ON_ERROR_STOP on
BEGIN;
SET LOCAL lock_timeout='5s';
LOCK TABLE book IN ACCESS EXCLUSIVE MODE;
\ir ../diagnostics/audit_credits.sql
CREATE TEMP TABLE old_credit ON COMMIT DROP AS SELECT * FROM checked;
DO $$
BEGIN
 IF EXISTS (SELECT FROM checked WHERE status='drift' OR book_id IS NULL OR credit IS NULL)
 OR EXISTS (SELECT FROM checked WHERE authors IS NULL AND credit <> '?')
 OR EXISTS (SELECT FROM parts WHERE fields IS NULL)
 THEN RAISE EXCEPTION 'Catalog differs from reviewed credits or contains invalid names'; END IF;
END $$;

CREATE TABLE authors (
 author_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 first_name text NOT NULL CHECK(first_name ~ '^[[:upper:]][[:alpha:].’''-]*( [[:upper:]][[:alpha:].’''-]*)*$'),
 last_name text NOT NULL CHECK(last_name ~ '^[[:upper:]’''-]+( [[:upper:]’''-]+)*$' AND last_name ~ '[[:upper:]]'),
 suffix text CHECK(suffix IN ('Jr.', 'Sr.', 'II', 'III', 'IV')),
 notes text
);
CREATE INDEX authors_lookup ON authors(last_name,first_name);
CREATE TABLE book_author (
 book_id bigint REFERENCES book ON DELETE CASCADE,
 author_id bigint NOT NULL REFERENCES authors ON DELETE RESTRICT,
 position integer CHECK(position>0),
 PRIMARY KEY(book_id,position),
 UNIQUE(book_id,author_id)
);
CREATE INDEX author_books ON book_author(author_id);
INSERT INTO authors(first_name,last_name,suffix)
 SELECT DISTINCT fields[1], fields[2], nullif(trim(fields[3]),'') FROM parts ORDER BY 2,1,3;
INSERT INTO book_author
 SELECT p.book_id,a.author_id,p.ord FROM parts p JOIN authors a
 ON a.first_name=p.fields[1] AND a.last_name=p.fields[2]
 AND a.suffix IS NOT DISTINCT FROM trim(p.fields[3]);

DROP VIEW parts, checked;
ALTER TABLE book RENAME TO book_record;
ALTER TABLE book_record RENAME COLUMN authors TO unresolved_authors;
ALTER TABLE book_record ADD COLUMN additional_authors boolean NOT NULL DEFAULT false;
UPDATE book_record b SET unresolved_authors=NULL, additional_authors=(c.status='partial list')
FROM old_credit c WHERE c.book_id=b.book_id AND c.status IN ('named','partial list');

-- Preserve old readers and automatic updates to ordinary book columns.
CREATE VIEW book AS
SELECT b.book_id,b.title,b.subtitle,
 coalesce((SELECT string_agg(concat_ws(' ',a.first_name,a.last_name,a.suffix),'; ' ORDER BY ba.position)
           FROM book_author ba JOIN authors a USING(author_id) WHERE ba.book_id=b.book_id)
           || CASE WHEN b.additional_authors THEN ' et al.' ELSE '' END,b.unresolved_authors) AS authors,
 b.publisher,b.edition_label,b.volume,b.publication_year,b.language,b.isbn,b.subject,b.notes
FROM book_record b;
\ir ../07_create_analysis_views.sql
\ir ../08_create_availability_views.sql
DO $$
BEGIN
 IF EXISTS (SELECT FROM old_credit c FULL JOIN book b USING(book_id)
            WHERE b.authors IS DISTINCT FROM c.authors OR b.book_id IS NULL OR c.book_id IS NULL)
 THEN RAISE EXCEPTION 'Author display changed'; END IF;
END $$;
SELECT count(*) AS authors, (SELECT count(*) FROM book_author) AS links FROM authors;
COMMIT;
