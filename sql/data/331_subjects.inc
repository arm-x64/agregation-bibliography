SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
CREATE TEMP TABLE subjects_331 (
 book_id bigint PRIMARY KEY, title text NOT NULL, subtitle text, authors text NOT NULL,
 publisher text, publication_year integer, edition_label text, volume text, isbn text NOT NULL,
 subject text CHECK (subject IS NULL), proposed_subject text NOT NULL CHECK (btrim(proposed_subject) <> ''),
 evidence text NOT NULL
) ON COMMIT DROP;
\copy pg_temp.subjects_331 FROM 'data/review/domaines-331.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')

DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM pg_temp.subjects_331) <> 70
 OR (SELECT encode(sha256(convert_to(string_agg(concat_ws(chr(9),
       book_id,title,coalesce(subtitle,''),authors,coalesce(publisher,''),coalesce(publication_year::text,''),
       coalesce(edition_label,''),coalesce(volume,''),isbn,'',proposed_subject,evidence),
       chr(10) ORDER BY book_id),'UTF8')),'hex') FROM pg_temp.subjects_331)
    IS DISTINCT FROM '3364ec4903be74da6c6e1f7e662897646f296d0c2ba2b062c0dc1f4caff6ac68'
 THEN RAISE EXCEPTION '331: expected PostgreSQL 17 and reviewed CSV'; END IF;
END $$;

LOCK TABLE public.book_record IN SHARE ROW EXCLUSIVE MODE;
LOCK TABLE public.authors, public.book_author, public.book_source IN SHARE MODE;
\if :undo331
\else
 LOCK TABLE public.dependency IN SHARE MODE;
 DO $$
 BEGIN
  IF (SELECT count(*) FROM public.book) <> 2320 OR
     (SELECT count(*) FROM public.book WHERE subject IS NULL) <> 1642 OR
     (SELECT count(*) FROM public.dependency) <> 38 OR
     (SELECT count(*) FROM public.book_source) <> 3221
  THEN RAISE EXCEPTION '331: expected checkpoint 330 counts'; END IF;
 END $$;
\endif

CREATE TEMP VIEW changes_331 AS
 SELECT book_id, title,
        CASE WHEN :'undo331'::boolean THEN proposed_subject ELSE subject END AS previous,
        CASE WHEN :'undo331'::boolean THEN subject ELSE proposed_subject END AS proposed
 FROM pg_temp.subjects_331;

DO $$
DECLARE changed integer;
BEGIN
 IF EXISTS (
   SELECT book_id,title,subtitle,authors,publisher,publication_year,edition_label,volume,isbn
   FROM pg_temp.subjects_331
   EXCEPT SELECT book_id,title,subtitle,authors,publisher,publication_year,edition_label,volume,isbn
   FROM public.book
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.subjects_331 EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '331: identity or provenance mismatch'; END IF;

 UPDATE public.book_record b SET subject=c.proposed
 FROM pg_temp.changes_331 c
 WHERE b.book_id=c.book_id AND b.subject IS NOT DISTINCT FROM c.previous;
 GET DIAGNOSTICS changed = ROW_COUNT;
 IF changed <> 70 OR EXISTS (
    SELECT book_id,proposed FROM pg_temp.changes_331
    EXCEPT SELECT book_id,subject FROM public.book
 ) THEN RAISE EXCEPTION '331: unexpected subject, entire batch cancelled'; END IF;
END $$;

SELECT book_id,title,previous,proposed FROM pg_temp.changes_331 ORDER BY book_id;
DROP VIEW pg_temp.changes_331;
