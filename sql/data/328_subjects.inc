-- Run the entry points from the repository root. Read only the client-side CSV.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
CREATE TEMP TABLE subjects_328 (
 book_id bigint PRIMARY KEY, title text NOT NULL, authors text NOT NULL,
 publisher text NOT NULL, publication_year integer NOT NULL, edition_label text,
 isbn text, old_subject text CHECK (old_subject IS NULL),
 subject text NOT NULL CHECK (btrim(subject) <> ''), topic text NOT NULL,
 work_node text, agreg_2027 text NOT NULL, evidence text NOT NULL, source text NOT NULL,
 verified_on text NOT NULL, confidence text NOT NULL CHECK (confidence='forte')
) ON COMMIT DROP;
\copy pg_temp.subjects_328 FROM 'data/review/domaines-328.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')

-- Bind the migration and its inverse to the same reviewed evidence and identities.
DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM pg_temp.subjects_328) <> 13
 OR (SELECT encode(sha256(convert_to(string_agg(concat_ws(chr(9),
       book_id,title,authors,publisher,publication_year,coalesce(edition_label,''),
       coalesce(isbn,''),'',subject,topic,coalesce(work_node,''),agreg_2027,evidence,
       source,verified_on,confidence),chr(10) ORDER BY book_id),'UTF8')),'hex')
     FROM pg_temp.subjects_328) IS DISTINCT FROM
     '1def80416f442c5f1d0f55e6bffa2b6d543c6f8dd19a975aff5230d3c372a0b6'
 THEN RAISE EXCEPTION '328: expected PostgreSQL 17 and reviewed CSV'; END IF;
END $$;

\if :undo328
 -- Undo does not require the graph to be frozen.
\else
 \ir 327_dependencies.inc
 DO $$
 BEGIN
  IF EXISTS (SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_327
             EXCEPT SELECT book_id,prerequisite_id,kind,note FROM public.dependency)
  THEN RAISE EXCEPTION '328: missing or edited step 327'; END IF;
 END $$;
\endif

LOCK TABLE public.book_record IN SHARE ROW EXCLUSIVE MODE;
LOCK TABLE public.authors, public.book_author, public.book_source IN SHARE MODE;
CREATE TEMP VIEW changes_328 AS
 SELECT book_id, title,
        CASE WHEN :'undo328'::boolean THEN subject ELSE old_subject END AS previous,
        CASE WHEN :'undo328'::boolean THEN old_subject ELSE subject END AS proposed
 FROM pg_temp.subjects_328;

DO $$
DECLARE changed integer;
BEGIN
 IF EXISTS (
   SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn
   FROM pg_temp.subjects_328
   EXCEPT SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn
   FROM public.book WHERE subtitle IS NULL AND volume IS NULL
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.subjects_328 EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '328: edition or source mismatch'; END IF;

 UPDATE public.book_record b SET subject=c.proposed
 FROM pg_temp.changes_328 c
 WHERE b.book_id=c.book_id AND b.subject IS NOT DISTINCT FROM c.previous;
 GET DIAGNOSTICS changed = ROW_COUNT;
 IF changed <> 13 OR EXISTS (
    SELECT book_id,proposed FROM pg_temp.changes_328
    EXCEPT SELECT book_id,subject FROM public.book
 ) THEN RAISE EXCEPTION '328: unexpected subject, entire batch cancelled'; END IF;
END $$;

SELECT book_id,title,previous,proposed FROM pg_temp.changes_328 ORDER BY book_id;
DROP VIEW pg_temp.changes_328;
