-- Run once in psql from the repository root after 11_credits35.sql.
\set ON_ERROR_STOP on
BEGIN;
SET LOCAL lock_timeout='5s';
LOCK TABLE book_record,authors,book_author IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE review(id bigint PRIMARY KEY,credit text NOT NULL,reason text NOT NULL,url text NOT NULL) ON COMMIT DROP;
\copy review FROM 'data/review/authors/credits17.tsv' WITH (FORMAT csv, DELIMITER E'\t', QUOTE E'\x01')
CREATE TEMP TABLE baseline(id bigint PRIMARY KEY,credit text,title text,volume text,publisher text,yr int,edition text,isbn text,subtitle text,aliases text) ON COMMIT DROP;
\copy baseline FROM 'data/review/authors/baseline.tsv' WITH (FORMAT csv, DELIMITER E'\t', HEADER true)
-- Keep the full credit and review evidence even when personal names are linked.
CREATE TABLE credit_review_17 AS
 SELECT r.id AS book_id,b.credit AS original_credit,r.credit AS decision,r.reason,r.url
 FROM review r JOIN baseline b USING(id);
ALTER TABLE credit_review_17 ADD PRIMARY KEY(book_id);
CREATE OR REPLACE VIEW book AS
SELECT b.book_id,b.title,b.subtitle,
 coalesce((SELECT string_agg(concat_ws(' ',a.first_name,a.last_name,a.suffix),'; ' ORDER BY ba.position)
           FROM book_author ba JOIN authors a USING(author_id) WHERE ba.book_id=b.book_id)
           || CASE WHEN b.additional_authors THEN ' et al.' ELSE '' END
           || coalesce('; ' || b.unresolved_authors,''),b.collective_credit,b.unresolved_authors) AS authors,
 b.publisher,b.edition_label,b.volume,b.publication_year,b.language,b.isbn,b.subject,b.notes
FROM book_record b;
DO $$
DECLARE r record; p record; aid bigint; fields text[];
BEGIN
 IF (SELECT count(*) FROM review)<>17 THEN RAISE EXCEPTION 'Incomplete review'; END IF;
 FOR r IN SELECT * FROM review ORDER BY id LOOP
   IF NOT EXISTS (SELECT FROM book_record b JOIN baseline s ON b.book_id=s.id
     WHERE b.book_id=r.id AND b.unresolved_authors=s.credit AND b.collective_credit IS NULL AND NOT b.additional_authors
     AND (b.title,b.volume,b.publisher,b.publication_year,b.edition_label,b.isbn,b.subtitle)
     IS NOT DISTINCT FROM (s.title,s.volume,s.publisher,s.yr,s.edition,s.isbn,s.subtitle))
     OR EXISTS(SELECT FROM book_author WHERE book_id=r.id)
   THEN RAISE EXCEPTION 'Book % changed since review',r.id; END IF;
   IF r.credit='?' THEN CONTINUE; END IF;
   IF left(r.credit,1)='@' THEN
     UPDATE book_record SET collective_credit=substr(r.credit,2),unresolved_authors=NULL WHERE book_id=r.id;
     IF (SELECT authors FROM book WHERE book_id=r.id) IS DISTINCT FROM substr(r.credit,2)
     THEN RAISE EXCEPTION 'Collective credit mismatch %',r.id; END IF;
     CONTINUE;
   END IF;
   FOR p IN SELECT * FROM unnest(string_to_array(regexp_replace(r.credit,'(; C[.] BEEF| et al[.])$',''),'; ')) WITH ORDINALITY AS c(label,pos) LOOP
     aid := (SELECT author_id FROM authors WHERE concat_ws(' ',first_name,last_name,suffix)=p.label);
     IF aid IS NULL THEN
       fields := regexp_match(p.label,'^(.+?) ([[:upper:]’''-]+(?: [[:upper:]’''-]+)*)$');
       INSERT INTO authors(first_name,last_name) VALUES(fields[1],fields[2]) RETURNING author_id INTO aid;
     END IF;
     INSERT INTO book_author(book_id,author_id,position) VALUES(r.id,aid,p.pos);
   END LOOP;
   UPDATE book_record SET unresolved_authors=CASE WHEN r.credit LIKE '%; C. BEEF' THEN 'C. BEEF' END,
      additional_authors=r.credit LIKE '% et al.' WHERE book_id=r.id;
   IF (SELECT authors FROM book WHERE book_id=r.id) IS DISTINCT FROM r.credit THEN
      RAISE EXCEPTION 'Credit mismatch %', r.id;
   END IF;
 END LOOP;
END $$;
SELECT count(*) FILTER(WHERE credit<>'?' AND credit NOT LIKE '@%' AND credit NOT LIKE '%; C. BEEF') AS personal,
 count(*) FILTER(WHERE credit LIKE '%; C. BEEF') AS partial,count(*) FILTER(WHERE credit LIKE '@%') AS collective,count(*) FILTER(WHERE credit='?') AS deferred FROM review;
COMMIT;
