-- Run once in psql from the repository root after 09_remaining.sql.
\set ON_ERROR_STOP on
BEGIN;
SET LOCAL lock_timeout='5s';
LOCK TABLE book_record,authors,book_author IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE review(id bigint PRIMARY KEY,credit text NOT NULL,reason text NOT NULL,url text NOT NULL) ON COMMIT DROP;
\copy review FROM 'data/review/authors/ocr.tsv' WITH (FORMAT csv, DELIMITER E'\t', QUOTE E'\x01')
CREATE TEMP TABLE baseline(id bigint PRIMARY KEY,credit text,title text,volume text,publisher text,yr int,edition text,isbn text,subtitle text,aliases text) ON COMMIT DROP;
\copy baseline FROM 'data/review/authors/baseline.tsv' WITH (FORMAT csv, DELIMITER E'\t', HEADER true)
DO $$
DECLARE r record; p record; aid bigint; fields text[];
BEGIN
 IF (SELECT count(*) FROM review)<>57 THEN RAISE EXCEPTION 'Incomplete review'; END IF;
 FOR r IN SELECT * FROM review ORDER BY id LOOP
   IF NOT EXISTS (SELECT FROM book_record b JOIN baseline s ON b.book_id=s.id
     WHERE b.book_id=r.id AND b.unresolved_authors=s.credit
     AND (b.title,b.volume,b.publisher,b.publication_year,b.edition_label,b.isbn,b.subtitle)
     IS NOT DISTINCT FROM (s.title,s.volume,s.publisher,s.yr,s.edition,s.isbn,s.subtitle))
     OR EXISTS(SELECT FROM book_author WHERE book_id=r.id)
   THEN RAISE EXCEPTION 'Book % changed since review',r.id; END IF;
   IF r.credit='?' OR r.credit LIKE 'fragment:%' THEN CONTINUE; END IF;
   FOR p IN SELECT * FROM unnest(string_to_array(regexp_replace(r.credit,' et al[.]$',''),'; ')) WITH ORDINALITY AS c(label,pos) LOOP
     aid := (SELECT author_id FROM authors WHERE concat_ws(' ',first_name,last_name,suffix)=p.label);
     IF aid IS NULL THEN
       fields := regexp_match(p.label,'^([^ ]+(?: [[:upper:]]\.)*) ([[:upper:]’''-]+)$');
       INSERT INTO authors(first_name,last_name) VALUES(fields[1],fields[2]) RETURNING author_id INTO aid;
     END IF;
     INSERT INTO book_author(book_id,author_id,position) VALUES(r.id,aid,p.pos);
   END LOOP;
   UPDATE book_record SET unresolved_authors=NULL,additional_authors=r.credit LIKE '% et al.' WHERE book_id=r.id;
   IF (SELECT authors FROM book WHERE book_id=r.id) IS DISTINCT FROM r.credit THEN
      RAISE EXCEPTION 'Credit mismatch %', r.id;
   END IF;
 END LOOP;
 UPDATE book_record SET title='Calcul infinitésimal' WHERE book_id=327 AND title='Jean Marc Garnier';
 IF NOT FOUND THEN RAISE EXCEPTION 'Check 327'; END IF;
 UPDATE book_record SET title='Foundations of mathematical analysis' WHERE book_id=932 AND title='TRUSS J.-K.. Foundations of mathematical analysis';
 IF NOT FOUND THEN RAISE EXCEPTION 'Check 932'; END IF;
 -- Jury p183 spans two imported rows. Use the complete Ellipses byline.
 IF NOT EXISTS (SELECT FROM book WHERE book_id=902 AND title='Analyse 1'
    AND publisher='Ellipses' AND authors='Sleiman YAMMINE')
 OR NOT EXISTS (SELECT FROM book WHERE book_id=2877 AND title='Analyse 1' AND publisher='Ellipses'
    AND authors='Marie-Claude SARMANT; Thérèse MERLIER; Philippe PILIBOSSIAN; Sleiman YAMMINE')
 THEN RAISE EXCEPTION 'Check Analyse 1'; END IF;
 UPDATE book_author SET position=4 WHERE book_id=902 AND position=1;
 INSERT INTO book_author(book_id,author_id,position)
 SELECT 902,author_id,position FROM book_author WHERE book_id=2877 AND position<4;
 IF (SELECT authors FROM book WHERE book_id=902) IS DISTINCT FROM (SELECT authors FROM book WHERE book_id=2877)
 THEN RAISE EXCEPTION 'Credit mismatch 902'; END IF;
END $$;
SELECT count(*) FILTER(WHERE credit<>'?' AND credit NOT LIKE 'fragment:%') AS resolved,count(*) FILTER(WHERE credit='?') AS deferred,
 count(*) FILTER(WHERE credit LIKE 'fragment:%') AS fragments FROM review;
COMMIT;

