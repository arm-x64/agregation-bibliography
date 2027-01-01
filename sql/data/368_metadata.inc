SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
CREATE TEMP TABLE metadata_342 (
 book_id bigint PRIMARY KEY, title text NOT NULL, subtitle text, authors text NOT NULL,
 publisher text, publication_year integer, edition_label text, volume text, isbn text,
 subject text NOT NULL, proposed_isbn text, proposed_publication_year integer,
 proposed_edition_label text, evidence text NOT NULL
) ON COMMIT DROP;
\copy pg_temp.metadata_342 FROM 'data/review/editions-368.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM pg_temp.metadata_342) <> 3
 OR (SELECT count(*) FROM pg_temp.metadata_342 WHERE isbn IS NULL AND proposed_isbn IS NOT NULL) <> 3
 OR (SELECT count(*) FROM pg_temp.metadata_342 WHERE publication_year IS NULL AND proposed_publication_year IS NOT NULL) <> 0
 OR (SELECT count(*) FROM pg_temp.metadata_342 WHERE edition_label IS NULL AND proposed_edition_label IS NOT NULL) <> 0
 OR EXISTS (SELECT 1 FROM pg_temp.metadata_342 WHERE (publisher IS NULL) IS DISTINCT FROM (book_id IN (1377,1565,1570)))
 OR EXISTS (SELECT 1 FROM pg_temp.metadata_342 WHERE
       (isbn IS NOT NULL AND isbn IS DISTINCT FROM proposed_isbn) OR
       (publication_year IS NOT NULL AND publication_year IS DISTINCT FROM proposed_publication_year) OR
       (edition_label IS NOT NULL AND edition_label IS DISTINCT FROM proposed_edition_label) OR
       (isbn,publication_year,edition_label) IS NOT DISTINCT FROM (proposed_isbn,proposed_publication_year,proposed_edition_label))
 OR (SELECT encode(sha256(convert_to(string_agg(concat_ws(chr(9),
       book_id,title,coalesce(subtitle,''),authors,coalesce(publisher,''),coalesce(publication_year::text,''),
       coalesce(edition_label,''),coalesce(volume,''),coalesce(isbn,''),subject,coalesce(proposed_isbn,''),
       coalesce(proposed_publication_year::text,''),coalesce(proposed_edition_label,''),evidence),
       chr(10) ORDER BY book_id),'UTF8')),'hex') FROM pg_temp.metadata_342)
    IS DISTINCT FROM 'fd4906a53f27057796d4288afe2dc812c9ffb8e27c3a256cb4d184b14235e6ce'
 THEN RAISE EXCEPTION '368 metadata: expected PostgreSQL 17 and reviewed CSV'; END IF;
END $$;

LOCK TABLE public.book_record IN SHARE ROW EXCLUSIVE MODE;
LOCK TABLE public.authors, public.book_author, public.book_source IN SHARE MODE;
DO $$
BEGIN
 IF (SELECT count(*) FROM public.book) <> 2320 OR
    (SELECT count(*) FROM public.book WHERE subject IS NULL) <> 64 OR
    (SELECT count(*) FROM public.book_source) <> 3221
 THEN RAISE EXCEPTION '368 metadata: unexpected catalogue counts'; END IF;
 IF EXISTS (
   SELECT book_id,title,subtitle,authors,publisher,volume,subject
   FROM pg_temp.metadata_342
   EXCEPT SELECT book_id,title,subtitle,authors,publisher,volume,subject FROM public.book
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.metadata_342 EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '368 metadata: identity or provenance mismatch'; END IF;
END $$;

-- Only newly assigned ISBNs are checked; existing identifiers are not rewritten.
DO $$
BEGIN
 IF EXISTS (
   SELECT 1 FROM pg_temp.metadata_342 c
   JOIN (SELECT book_id, upper(regexp_replace(isbn,'[^0-9Xx]','','g')) AS code
         FROM public.book_record WHERE isbn IS NOT NULL) b
   ON (CASE length(b.code) WHEN 10 THEN '978'||left(b.code,9)
                           WHEN 13 THEN left(b.code,12) END)=left(c.proposed_isbn,12)
   WHERE c.isbn IS NULL AND c.proposed_isbn IS NOT NULL AND b.book_id<>c.book_id
 ) OR EXISTS (
   SELECT left(proposed_isbn,12) FROM pg_temp.metadata_342 WHERE isbn IS NULL AND proposed_isbn IS NOT NULL
   GROUP BY left(proposed_isbn,12) HAVING count(*)>1
 ) THEN RAISE EXCEPTION '368 metadata: ISBN collision'; END IF;
END $$;

CREATE TEMP VIEW changes_368_metadata AS
 SELECT book_id,title,subject,
        CASE WHEN :'undo368metadata'::boolean THEN proposed_isbn ELSE isbn END AS previous_isbn,
        CASE WHEN :'undo368metadata'::boolean THEN isbn ELSE proposed_isbn END AS new_isbn,
        CASE WHEN :'undo368metadata'::boolean THEN proposed_publication_year ELSE publication_year END AS previous_year,
        CASE WHEN :'undo368metadata'::boolean THEN publication_year ELSE proposed_publication_year END AS new_year,
        CASE WHEN :'undo368metadata'::boolean THEN proposed_edition_label ELSE edition_label END AS previous_edition,
        CASE WHEN :'undo368metadata'::boolean THEN edition_label ELSE proposed_edition_label END AS new_edition
 FROM pg_temp.metadata_342;
DO $$
DECLARE changed integer;
BEGIN
 UPDATE public.book_record b SET isbn=c.new_isbn, publication_year=c.new_year, edition_label=c.new_edition
 FROM pg_temp.changes_368_metadata c
 WHERE b.book_id=c.book_id AND b.isbn IS NOT DISTINCT FROM c.previous_isbn
    AND b.publication_year IS NOT DISTINCT FROM c.previous_year
    AND b.edition_label IS NOT DISTINCT FROM c.previous_edition;
 GET DIAGNOSTICS changed = ROW_COUNT;
 IF changed <> 3 OR EXISTS (
    SELECT book_id,new_isbn,new_year,new_edition FROM pg_temp.changes_368_metadata
    EXCEPT SELECT book_id,isbn,publication_year,edition_label FROM public.book
 ) THEN RAISE EXCEPTION '368 metadata: unexpected old values, entire batch cancelled'; END IF;
END $$;
SELECT book_id,title,previous_isbn,new_isbn,previous_year,new_year,previous_edition,new_edition
FROM pg_temp.changes_368_metadata ORDER BY book_id;
DROP VIEW pg_temp.changes_368_metadata;
