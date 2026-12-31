BEGIN;
CREATE TEMP TABLE targets(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,partial boolean,old_count int) ON COMMIT DROP;
INSERT INTO targets VALUES
(256,'Cours de mathématiques pures et appliquées. Volume 1 : Algèbre et géométrie','Jean-Pierre RAMIS; André WARUSFEL et al.',NULL,'De Boeck',true,2),
(1099,'Mathématiques L2 (collection Pearson)','Jean-Pierre MARCO; Philippe THIEULLEN; Jacques-Arthur WEIL et al.','Pearson Éducation','Pearson Éducation',true,3),
(1268,'Mathématiques L2 : cours complet avec 700 tests et exercices corrigés','Jean-Pierre MARCO; Philippe THIEULLEN; Jacques-Arthur WEIL',NULL,'Pearson Éducation',false,3),
(2353,'Mathématiques L2','Jean-Pierre MARCO',NULL,'Pearson Éducation',false,1);
CREATE TEMP TABLE roster(id bigint,position int,author_id bigint,PRIMARY KEY(id,position),UNIQUE(id,author_id)) ON COMMIT DROP;
-- Exact 13 chapter authors corroborated by the 2017/2019 jury and verified notice 499.
INSERT INTO roster SELECT t.id,ba.position+t.old_count,ba.author_id FROM targets t CROSS JOIN book_author ba WHERE t.id IN (1099,1268,2353) AND ba.book_id=499;
INSERT INTO roster VALUES (256,3,669);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1177 OR (SELECT count(*) FROM book_author)<>3670 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM targets v LEFT JOIN book b ON b.book_id=v.id LEFT JOIN book_record r ON r.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL OR r.additional_authors IS DISTINCT FROM v.partial OR r.unresolved_authors IS NOT NULL OR (SELECT count(*) FROM book_author a WHERE a.book_id=v.id)<>v.old_count) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=499 AND authors='Joël BENOIST; Hassan BOUALEM; Robert BROUZET; Alexandre CABOT; Marie-Line CHABANOL; Jacques FÉJOZ; Laurent LAZZARINI; Roger MANSUY; Laurent MESNAGER; Sihem MESNAGER; Denis PENNEQUIN; Alain YGER; Mohamed ZARRABI') OR NOT EXISTS(SELECT FROM authors WHERE author_id=669 AND first_name='François' AND last_name='MOULIN' AND suffix IS NULL) THEN RAISE EXCEPTION 'Verified roster mismatch'; END IF;
 IF (SELECT count(*) FROM roster)<>40 OR EXISTS(SELECT FROM roster n JOIN old_credits o ON o.book_id=n.id WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
END $$;
INSERT INTO book_author(book_id,author_id,position) SELECT id,author_id,position FROM roster;
UPDATE book_record b SET publisher=v.new_pub,additional_authors=CASE WHEN b.book_id=1099 THEN false ELSE b.additional_authors END FROM targets v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'additional_authors') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'additional_authors') OR (NOT EXISTS(SELECT FROM targets v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b)) OR b.additional_authors IS DISTINCT FROM (s.additional_authors AND s.book_id<>1099)) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF EXISTS(SELECT FROM targets v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub) THEN RAISE EXCEPTION 'Publisher update failed'; END IF;
 IF EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT id,author_id,position FROM roster)) OR EXISTS(SELECT id,author_id,position FROM roster EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Credit mismatch'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT count(*)-(SELECT count(*) FROM old_credits) AS added_links FROM book_author;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM targets) ORDER BY book_id;
ROLLBACK;
