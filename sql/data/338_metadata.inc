SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
CREATE TEMP TABLE metadata_338 (
 book_id bigint PRIMARY KEY, title text NOT NULL, subtitle text, authors text NOT NULL,
 publisher text NOT NULL, publication_year integer, edition_label text, volume text, isbn text,
 subject text NOT NULL, proposed_isbn text NOT NULL, proposed_publication_year integer NOT NULL,
 proposed_edition_label text, evidence text NOT NULL
) ON COMMIT DROP;
\copy pg_temp.metadata_338 FROM 'data/review/editions-338.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM pg_temp.metadata_338) <> 15
 OR (SELECT count(*) FROM pg_temp.metadata_338 WHERE isbn IS NULL AND proposed_isbn IS NOT NULL) <> 14
 OR (SELECT count(*) FROM pg_temp.metadata_338 WHERE publication_year IS NULL AND proposed_publication_year IS NOT NULL) <> 1
 OR EXISTS (SELECT 1 FROM pg_temp.metadata_338 WHERE
       (isbn IS NOT NULL AND isbn IS DISTINCT FROM proposed_isbn) OR
       (publication_year IS NOT NULL AND publication_year IS DISTINCT FROM proposed_publication_year) OR
       edition_label IS DISTINCT FROM proposed_edition_label)
 OR (SELECT encode(sha256(convert_to(string_agg(concat_ws(chr(9),
       book_id,title,coalesce(subtitle,''),authors,publisher,coalesce(publication_year::text,''),
       coalesce(edition_label,''),coalesce(volume,''),coalesce(isbn,''),subject,proposed_isbn,
       proposed_publication_year,coalesce(proposed_edition_label,''),evidence),
       chr(10) ORDER BY book_id),'UTF8')),'hex') FROM pg_temp.metadata_338)
    IS DISTINCT FROM 'e6405ff0a497d08f5ced8c3f321ec5b7e822838ad79c899a739303533bceaf54'
 THEN RAISE EXCEPTION '338 metadata: expected PostgreSQL 17 and reviewed CSV'; END IF;
END $$;

LOCK TABLE public.book_record IN SHARE ROW EXCLUSIVE MODE;
LOCK TABLE public.authors, public.book_author, public.book_source IN SHARE MODE;

-- Do not depend on graph counts or modify any source, stock, subject or graph data.
DO $$
BEGIN
 IF (SELECT count(*) FROM public.book) <> 2320 OR
    (SELECT count(*) FROM public.book WHERE subject IS NULL) <> 64 OR
    (SELECT count(*) FROM public.book_source) <> 3221
 THEN RAISE EXCEPTION '338 metadata: unexpected catalogue counts'; END IF;
 IF EXISTS (
   SELECT book_id,title,subtitle,authors,publisher,volume,subject
   FROM pg_temp.metadata_338
   EXCEPT SELECT book_id,title,subtitle,authors,publisher,volume,subject
   FROM public.book
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.metadata_338 EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '338 metadata: identity or provenance mismatch'; END IF;
END $$;

-- Collision detection uses ISBN-13 stem (12 digits) or equivalent ISBN-10 stem,
-- ignoring punctuation and check digit conservatively. Existing ISBNs are never rewritten.
DO $$
BEGIN
 IF EXISTS (
   SELECT 1 FROM pg_temp.metadata_338 c
   JOIN (SELECT book_id, upper(regexp_replace(isbn,'[^0-9Xx]','','g')) AS code
         FROM public.book_record WHERE isbn IS NOT NULL) b
   ON (CASE length(b.code) WHEN 10 THEN '978'||left(b.code,9)
                           WHEN 13 THEN left(b.code,12) END)=left(c.proposed_isbn,12)
   WHERE c.isbn IS NULL AND b.book_id<>c.book_id
 ) OR EXISTS (
   SELECT left(proposed_isbn,12) FROM pg_temp.metadata_338
   GROUP BY left(proposed_isbn,12) HAVING count(*)>1
 ) THEN RAISE EXCEPTION '338 metadata: ISBN collision'; END IF;
END $$;

CREATE TEMP VIEW changes_338_metadata AS
 SELECT book_id,title,subject,
        CASE WHEN :'undo338metadata'::boolean THEN proposed_isbn ELSE isbn END AS previous_isbn,
        CASE WHEN :'undo338metadata'::boolean THEN isbn ELSE proposed_isbn END AS new_isbn,
        CASE WHEN :'undo338metadata'::boolean THEN proposed_publication_year ELSE publication_year END AS previous_year,
        CASE WHEN :'undo338metadata'::boolean THEN publication_year ELSE proposed_publication_year END AS new_year,
        edition_label
 FROM pg_temp.metadata_338;

DO $$
DECLARE changed integer;
BEGIN
 UPDATE public.book_record b SET isbn=c.new_isbn, publication_year=c.new_year
 FROM pg_temp.changes_338_metadata c
 WHERE b.book_id=c.book_id AND b.isbn IS NOT DISTINCT FROM c.previous_isbn
    AND b.publication_year IS NOT DISTINCT FROM c.previous_year
    AND b.edition_label IS NOT DISTINCT FROM c.edition_label;
 GET DIAGNOSTICS changed = ROW_COUNT;
 IF changed <> 15 OR EXISTS (
    SELECT book_id,new_isbn,new_year FROM pg_temp.changes_338_metadata
    EXCEPT SELECT book_id,isbn,publication_year FROM public.book
 ) THEN RAISE EXCEPTION '338 metadata: unexpected old values, entire batch cancelled'; END IF;
END $$;

SELECT book_id,title,previous_isbn,new_isbn,previous_year,new_year
FROM pg_temp.changes_338_metadata ORDER BY book_id;
DROP VIEW pg_temp.changes_338_metadata;
