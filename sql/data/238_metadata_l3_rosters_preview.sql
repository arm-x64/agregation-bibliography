BEGIN;
CREATE TEMP TABLE targets(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int) ON COMMIT DROP;
INSERT INTO targets VALUES
(1325,'Thèmes de probabilités et statistique','Paul S. TOULOUSE',NULL,'Dunod',NULL),
(1985,'Mathématiques L3 : Algèbre','Aviva SZPIRGLAS','Pearson','Pearson',NULL),
(2040,'Mathématiques en situation issues de l''épreuve de modélisation de l''agrégation','Claudine RUGET','Scopos','Springer',2001),
(2354,'Mathématiques L3 : Analyse : cours complet avec 600 tests et exercices corrigés','Jean-Pierre MARCO',NULL,'Pearson Éducation',NULL);
CREATE TEMP TABLE roster(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO roster VALUES
(2354,2,'Hakim','BOUMAZA'),(2354,3,'Benjamin','COLLAS'),(2354,4,'Stéphane','COLLION'),(2354,5,'Marie','DELLINGER'),(2354,6,'Zoé','FAGET'),(2354,7,'Laurent','LAZZARINI'),(2354,8,'Florent','SCHAFFHAUSER'),
(1985,2,'François','ARNAULT'),(1985,3,'Gilles','BAILLY-MAÎTRE'),(1985,4,'Yves','BENJAMIN'),(1985,5,'Philippe','DU BOIS'),(1985,6,'Lionel','DUCOS'),(1985,7,'Aurélien','GALATEAU'),(1985,8,'Henri','LOMBARDI'),(1985,9,'Cécile','POIRIER'),(1985,10,'Claude','QUITTÉ'),(1985,11,'Maxime','REBOUT'),(1985,12,'Matthieu','ROMAGNY'),(1985,13,'Julien','ROQUES');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1169 OR (SELECT count(*) FROM book_author)<>3641 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM targets v LEFT JOIN book b ON b.book_id=v.id LEFT JOIN book_record r ON r.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS DISTINCT FROM v.old_year OR b.isbn IS NOT NULL OR b.edition_label IS NOT NULL OR r.additional_authors OR r.unresolved_authors IS NOT NULL OR (SELECT count(*) FROM book_author a WHERE a.book_id=v.id)<>1) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM roster v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)<>1) THEN RAISE EXCEPTION 'Authority mismatch'; END IF;
END $$;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM roster v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>19 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Unexpected new credit'; END IF;
 IF EXISTS(SELECT FROM new_credits n WHERE NOT EXISTS(SELECT FROM old_credits o WHERE o.book_id=CASE n.book_id WHEN 2354 THEN 1096 WHEN 1985 THEN 1097 END AND o.author_id=n.author_id)) THEN RAISE EXCEPTION 'Roster mismatch with corroborating record'; END IF;
END $$;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
UPDATE book_record b SET publisher=v.new_pub FROM targets v WHERE b.book_id=v.id AND b.publisher IS DISTINCT FROM v.new_pub;
DO $$
BEGIN
 IF EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher') IS DISTINCT FROM (to_jsonb(b)-'publisher') OR (NOT EXISTS(SELECT FROM targets v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF EXISTS(SELECT FROM targets v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub) THEN RAISE EXCEPTION 'Publisher update failed'; END IF;
 IF EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT count(*)-(SELECT count(*) FROM old_credits) AS added_links FROM book_author;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM targets) ORDER BY book_id;
ROLLBACK;
