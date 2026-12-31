BEGIN;
CREATE TEMP TABLE roster_target(id bigint PRIMARY KEY,title text,old_credit text) ON COMMIT DROP;
INSERT INTO roster_target VALUES
(376,'Mathématiques L1','Jean-Pierre MARCO; Laurent LAZZARINI; Hassan BOUALEM; Robert BROUZET et al.'),
(499,'Math L2, Cours complet avec 700 tests et exercices corrigés','Joël BENOIST et al.'),
(1029,'MATHS MPSI-MP2I','Michaël BAGES et al.'),
(1033,'Mathématique L1','Hassan BOUALEM; Robert BROUZET; Bernhard ELSNER; Laurent KACZMAREK et al.'),
(1081,'Mathématiques : Algèbre L3','Aviva SZPIRGLAS et al.');
CREATE TEMP TABLE roster_credit(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position),UNIQUE(id,first_name,last_name)) ON COMMIT DROP;
INSERT INTO roster_credit VALUES
(376,1,'Jean-Pierre','MARCO'),(376,2,'Laurent','LAZZARINI'),(376,3,'Hassan','BOUALEM'),(376,4,'Robert','BROUZET'),(376,5,'Bernhard','ELSNER'),(376,6,'Laurent','KACZMAREK'),(376,7,'Denis','PENNEQUIN'),
(499,1,'Joël','BENOIST'),(499,2,'Hassan','BOUALEM'),(499,3,'Robert','BROUZET'),(499,4,'Alexandre','CABOT'),(499,5,'Marie-Line','CHABANOL'),(499,6,'Jacques','FÉJOZ'),(499,7,'Laurent','LAZZARINI'),(499,8,'Roger','MANSUY'),(499,9,'Laurent','MESNAGER'),(499,10,'Sihem','MESNAGER'),(499,11,'Denis','PENNEQUIN'),(499,12,'Alain','YGER'),(499,13,'Mohamed','ZARRABI'),
(1029,1,'Michaël','BAGES'),(1029,2,'Pierre','BERNARD'),(1029,3,'Christine','LAGRANGE'),(1029,4,'Jérôme','LEVIE'),(1029,5,'Mathieu','MANSUY'),(1029,6,'Julien','FRESLON'),(1029,7,'Marie','HÉZARD'),(1029,8,'Jérôme','POINEAU'),(1029,9,'Amaury','FRESLON'),
(1033,1,'Hassan','BOUALEM'),(1033,2,'Robert','BROUZET'),(1033,3,'Bernhard','ELSNER'),(1033,4,'Laurent','KACZMAREK'),(1033,5,'Denis','PENNEQUIN'),
(1081,1,'Aviva','SZPIRGLAS'),(1081,2,'François','ARNAULT'),(1081,3,'Gilles','BAILLY-MAÎTRE'),(1081,4,'Yves','BENJAMIN'),(1081,5,'Philippe','DU BOIS'),(1081,6,'Lionel','DUCOS'),(1081,7,'Aurélien','GALATEAU'),(1081,8,'Henri','LOMBARDI'),(1081,9,'Cécile','POIRIER'),(1081,10,'Claude','QUITTÉ'),(1081,11,'Maxime','REBOUT'),(1081,12,'Matthieu','ROMAGNY'),(1081,13,'Julien','ROQUES');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1147 OR (SELECT count(*) FROM book_author)<>3585 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM roster_target v LEFT JOIN book b ON b.book_id=v.id LEFT JOIN book_record r ON r.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.old_credit OR NOT r.additional_authors OR r.unresolved_authors IS NOT NULL) THEN RAISE EXCEPTION 'Roster precondition failed'; END IF;
 IF EXISTS(SELECT FROM roster_credit v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
CREATE TEMP TABLE new_author ON COMMIT DROP AS SELECT DISTINCT v.first_name,v.last_name FROM roster_credit v WHERE NOT EXISTS(SELECT FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL);
DO $$
BEGIN
 IF EXISTS(SELECT FROM new_author n JOIN authors a ON lower(translate(a.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAAIIOOUUUC'))=lower(translate(n.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAAIIOOUUUC')) AND lower(left(a.first_name,1))=lower(left(n.first_name,1))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name,first_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM roster_credit v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM expected_credits)<>(SELECT count(*) FROM roster_credit) THEN RAISE EXCEPTION 'Author identity resolution failed'; END IF;
 IF EXISTS(SELECT book_id,author_id FROM old_credits WHERE book_id IN (SELECT id FROM roster_target) EXCEPT SELECT book_id,author_id FROM expected_credits) THEN RAISE EXCEPTION 'Existing relationship absent from roster'; END IF;
END $$;
-- Move existing positions temporarily to avoid position uniqueness collisions.
UPDATE book_author SET position=position+1000 WHERE book_id IN (SELECT id FROM roster_target);
UPDATE book_author a SET position=v.position FROM expected_credits v WHERE a.book_id=v.book_id AND a.author_id=v.author_id;
INSERT INTO book_author(book_id,author_id,position) SELECT v.book_id,v.author_id,v.position FROM expected_credits v WHERE NOT EXISTS(SELECT FROM old_credits o WHERE o.book_id=v.book_id AND o.author_id=v.author_id);
UPDATE book_record SET additional_authors=false WHERE book_id IN (SELECT id FROM roster_target);
DO $$
BEGIN
 IF EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'additional_authors') IS DISTINCT FROM (to_jsonb(b)-'additional_authors') OR b.additional_authors IS DISTINCT FROM (s.additional_authors AND NOT EXISTS(SELECT FROM roster_target v WHERE v.id=s.book_id))) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected authority change'; END IF;
 IF EXISTS(SELECT book_id,author_id FROM old_credits EXCEPT SELECT book_id,author_id FROM book_author) OR EXISTS(SELECT * FROM old_credits WHERE book_id NOT IN (SELECT id FROM roster_target) EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits WHERE book_id NOT IN (SELECT id FROM roster_target) UNION ALL SELECT * FROM expected_credits)) OR EXISTS(SELECT * FROM expected_credits EXCEPT SELECT * FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT count(*) AS inserted_author_count FROM inserted_authors;
SELECT count(*)-(SELECT count(*) FROM old_credits) AS added_links FROM book_author;
SELECT book_id,title,authors,isbn FROM book WHERE book_id IN (SELECT id FROM roster_target) ORDER BY book_id;
ROLLBACK;
