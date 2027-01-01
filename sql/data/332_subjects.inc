SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
CREATE TEMP TABLE subjects_332 (
 book_id bigint PRIMARY KEY, title text NOT NULL, subtitle text, authors text NOT NULL,
 publisher text, publication_year integer, edition_label text, volume text, isbn text,
 subject text CHECK (subject IS NULL), proposed_subject text NOT NULL CHECK (btrim(proposed_subject) <> ''),
 evidence text NOT NULL
) ON COMMIT DROP;
\copy pg_temp.subjects_332 FROM 'data/review/domaines-332.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')

DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM pg_temp.subjects_332) <> 347
 OR (SELECT encode(sha256(convert_to(string_agg(concat_ws(chr(9),
       book_id,title,coalesce(subtitle,''),authors,coalesce(publisher,''),coalesce(publication_year::text,''),
       coalesce(edition_label,''),coalesce(volume,''),coalesce(isbn,''),'',proposed_subject,evidence),
       chr(10) ORDER BY book_id),'UTF8')),'hex') FROM pg_temp.subjects_332)
    IS DISTINCT FROM 'b389d43a4e59fd1bfb80e5b800e7f8373ed5ab618fb461e70553d6ff1dae9de0'
 THEN RAISE EXCEPTION '332 subjects: expected PostgreSQL 17 and reviewed CSV'; END IF;
END $$;

LOCK TABLE public.book_record IN SHARE ROW EXCLUSIVE MODE;
LOCK TABLE public.authors, public.book_author, public.book_source IN SHARE MODE;
\if :undo332subjects
\else
 DO $$
 BEGIN
  IF (SELECT count(*) FROM public.book) <> 2320 OR
     (SELECT count(*) FROM public.book WHERE subject IS NULL) <> 1572 OR
     (SELECT count(*) FROM public.book_source) <> 3221
  THEN RAISE EXCEPTION '332 subjects: expected checkpoint 331 counts'; END IF;
 END $$;
\endif

-- Deliberately independent of the graph part of checkpoint 332.
CREATE TEMP VIEW changes_332 AS
 SELECT book_id, title,
        CASE WHEN :'undo332subjects'::boolean THEN proposed_subject ELSE subject END AS previous,
        CASE WHEN :'undo332subjects'::boolean THEN subject ELSE proposed_subject END AS proposed
 FROM pg_temp.subjects_332;

DO $$
DECLARE changed integer;
BEGIN
 IF EXISTS (
   SELECT book_id,title,subtitle,authors,publisher,publication_year,edition_label,volume,isbn
   FROM pg_temp.subjects_332
   EXCEPT SELECT book_id,title,subtitle,authors,publisher,publication_year,edition_label,volume,isbn
   FROM public.book
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.subjects_332 EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '332 subjects: identity or provenance mismatch'; END IF;

 UPDATE public.book_record b SET subject=c.proposed
 FROM pg_temp.changes_332 c
 WHERE b.book_id=c.book_id AND b.subject IS NOT DISTINCT FROM c.previous;
 GET DIAGNOSTICS changed = ROW_COUNT;
 IF changed <> 347 OR EXISTS (
    SELECT book_id,proposed FROM pg_temp.changes_332
    EXCEPT SELECT book_id,subject FROM public.book
 ) THEN RAISE EXCEPTION '332 subjects: unexpected subject, entire batch cancelled'; END IF;
END $$;

SELECT book_id,title,previous,proposed FROM pg_temp.changes_332 ORDER BY book_id;
DROP VIEW pg_temp.changes_332;
