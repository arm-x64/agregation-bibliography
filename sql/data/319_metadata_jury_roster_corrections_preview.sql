BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_title text,new_year int,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(961,'Problèmes de distributions','Claude ZUILY; Hervé QUEFFÉLEC','Cassini','Problèmes de distributions et d''équations aux dérivées partielles',2010,NULL,'9782842251499'),
(1029,'MATHS MPSI-MP2I','Michaël BAGES; Pierre BERNARD; Christine LAGRANGE; Jérôme LEVIE; Mathieu MANSUY; Julien FRESLON; Marie HÉZARD; Jérôme POINEAU; Amaury FRESLON','Dunod','Maths MPSI-MP2I : Exercices incontournables',2023,'5e édition','9782100828845'),
(1064,'Algèbre pour la licence 3','Pascal BOYER','Dunod','Algèbre pour la licence 3',2006,NULL,'9782100494989');
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE removed_credit ON COMMIT DROP AS SELECT o.* FROM old_credits o JOIN authors a USING(author_id) WHERE o.book_id=961 AND a.first_name='Hervé' AND a.last_name='QUEFFÉLEC' AND a.suffix IS NULL;
CREATE TEMP TABLE new_risler ON COMMIT DROP AS SELECT 1064::bigint AS book_id,a.author_id,1::int AS position FROM authors a JOIN book_author ba USING(author_id) WHERE a.first_name='Jean-Jacques' AND a.last_name='RISLER' AND a.suffix IS NULL AND ba.book_id=1543;
CREATE TEMP TABLE reordered_boyer ON COMMIT DROP AS SELECT o.book_id,o.author_id,2::int AS position FROM old_credits o JOIN authors a USING(author_id) WHERE o.book_id=1064 AND a.first_name='Pascal' AND a.last_name='BOYER' AND a.suffix IS NULL;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT book_id,author_id,position FROM old_credits WHERE book_id<>1064 AND NOT EXISTS(SELECT FROM removed_credit r WHERE r.book_id=old_credits.book_id AND r.author_id=old_credits.author_id) UNION ALL SELECT * FROM new_risler UNION ALL SELECT * FROM reordered_boyer;
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3865 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.volume IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(v.isbn,12)=left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
 IF (SELECT count(*) FROM removed_credit)<>1 OR (SELECT count(*) FROM new_risler)<>1 OR (SELECT count(*) FROM reordered_boyer)<>1 OR (SELECT count(*) FROM old_credits WHERE book_id=1064)<>1 OR (SELECT count(*) FROM old_credits WHERE book_id=961)<>2 OR (SELECT count(*) FROM expected_credits)<>3865 THEN RAISE EXCEPTION 'Unexpected credit precondition'; END IF;
END $$;
DELETE FROM book_author b USING removed_credit r WHERE b.book_id=r.book_id AND b.author_id=r.author_id;
UPDATE book_author b SET position=r.position FROM reordered_boyer r WHERE b.book_id=r.book_id AND b.author_id=r.author_id;
INSERT INTO book_author(book_id,author_id,position) SELECT book_id,author_id,position FROM new_risler;
UPDATE book_record b SET publication_year=v.new_year,isbn=v.isbn,edition_label=v.new_edition,title=v.new_title FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'isbn'-'edition_label'-'title') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'isbn'-'edition_label'-'title') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.isbn IS DISTINCT FROM v.isbn OR b.edition_label IS DISTINCT FROM v.new_edition OR b.title IS DISTINCT FROM v.new_title) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3865 OR EXISTS(SELECT * FROM expected_credits EXCEPT SELECT book_id,author_id,position FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT SELECT * FROM expected_credits) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=961 AND authors='Claude ZUILY') OR NOT EXISTS(SELECT FROM book WHERE book_id=1064 AND authors='Jean-Jacques RISLER; Pascal BOYER') THEN RAISE EXCEPTION 'Unexpected roster'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;

