BEGIN;
CREATE TEMP TABLE targets(id bigint PRIMARY KEY,title text,credit text,publisher text,year int,edition text,old_credit_count int) ON COMMIT DROP;
INSERT INTO targets VALUES
(1185,'Introduction à l''algorithmique. Cours et exercices','Thomas H. CORMEN',NULL,NULL,'2',1),
(1640,'Algèbre L3','Aviva SZPIRGLAS','Pearson',2009,NULL,1),
(3010,'Exercices de mathématiques pour l’agrégation : Analyse, tome 1','Antoine CHAMBERT-LOIR','Masson',1997,'2e édition',1),
(3158,'Introduction to Algorithms','Thomas H. CORMEN; Charles E. LEISERSON; Ronald L. RIVEST','MIT Press',2001,'2nd ed.',3);
CREATE TEMP TABLE roster(id bigint,position int,first_name text,last_name text,witness bigint,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO roster VALUES
(1185,2,'Charles E.','LEISERSON',1550),(1185,3,'Ronald L.','RIVEST',1550),(1185,4,'Clifford','STEIN',1550),
(1640,2,'François','ARNAULT',1097),(1640,3,'Gilles','BAILLY-MAÎTRE',1097),(1640,4,'Yves','BENJAMIN',1097),(1640,5,'Philippe','DU BOIS',1097),(1640,6,'Lionel','DUCOS',1097),(1640,7,'Aurélien','GALATEAU',1097),(1640,8,'Henri','LOMBARDI',1097),(1640,9,'Cécile','POIRIER',1097),(1640,10,'Claude','QUITTÉ',1097),(1640,11,'Maxime','REBOUT',1097),(1640,12,'Matthieu','ROMAGNY',1097),(1640,13,'Julien','ROQUES',1097),
(3010,2,'Stéfane','FERMIGIER',569),(3010,3,'Vincent','MAILLOT',569),
(3158,4,'Clifford','STEIN',1550);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1177 OR (SELECT count(*) FROM book_author)<>3710 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM targets v LEFT JOIN book b ON b.book_id=v.id LEFT JOIN book_record r ON r.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.publisher OR b.publication_year IS DISTINCT FROM v.year OR b.isbn IS NOT NULL OR b.edition_label IS DISTINCT FROM v.edition OR r.additional_authors OR r.unresolved_authors IS NOT NULL OR (SELECT count(*) FROM book_author a WHERE a.book_id=v.id)<>v.old_credit_count) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM roster v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)<>1) THEN RAISE EXCEPTION 'Authority mismatch'; END IF;
END $$;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM roster v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>18 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Unexpected new credit'; END IF;
 IF EXISTS(SELECT FROM new_credits n JOIN roster r ON r.id=n.book_id AND r.position=n.position WHERE NOT EXISTS(SELECT FROM old_credits o WHERE o.book_id=r.witness AND o.author_id=n.author_id)) THEN RAISE EXCEPTION 'Roster mismatch with corroborating record'; END IF;
END $$;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
DO $$
BEGIN
 IF EXISTS(SELECT * FROM old_books EXCEPT SELECT * FROM book_record) OR EXISTS(SELECT * FROM book_record EXCEPT SELECT * FROM old_books) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT count(*)-(SELECT count(*) FROM old_credits) AS added_links FROM book_author;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM targets) ORDER BY book_id;
ROLLBACK;
