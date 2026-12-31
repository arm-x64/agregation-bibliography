BEGIN;
CREATE TEMP TABLE new_author(first_name text,last_name text,PRIMARY KEY(first_name,last_name)) ON COMMIT DROP;
INSERT INTO new_author VALUES ('David','DELAUNAY'),('Marie-Cécile','DARRACQ'),('Erik','THOMAS');
CREATE TEMP TABLE credit_review(id bigint,position int,first_name text,last_name text,expected_title text,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO credit_review VALUES
(1647,1,'David','DELAUNAY','Exercices d''analyse : MP'),
(1688,1,'David','DELAUNAY','Exercices d''algèbre et de probabilités : MP/MP*'),
(1694,1,'Marie-Cécile','DARRACQ','Mathématiques pour le CAPES : probabilités'),
(1694,2,'Jean-Étienne','ROMBALDI','Mathématiques pour le CAPES : probabilités'),
(1695,1,'Marie-Cécile','DARRACQ','Probabilités pour la licence'),
(1695,2,'Jean-Étienne','ROMBALDI','Probabilités pour la licence'),
(1712,1,'Erik','THOMAS','44 problèmes olympiens de mathématiques : problèmes corrigés de la MPSI à l''agrégation'),
(1714,1,'Marie-Cécile','DARRACQ','Mathématiques pour le CAPES : algèbre et géométrie : cours complet avec 200 exercices et problèmes corrigés'),
(1714,2,'Jean-Étienne','ROMBALDI','Mathématiques pour le CAPES : algèbre et géométrie : cours complet avec 200 exercices et problèmes corrigés'),
(1718,1,'Marie-Cécile','DARRACQ','Analyse pour la licence'),
(1718,2,'Jean-Étienne','ROMBALDI','Analyse pour la licence');
CREATE TEMP TABLE field_review(id bigint PRIMARY KEY,title text,old_publisher text,new_publisher text,old_year int,new_year int,old_edition text,new_edition text,new_isbn text) ON COMMIT DROP;
INSERT INTO field_review VALUES
(659,'Exercices de mathématiques Oraux X-ens Algèbre 1','Cassini','Cassini',2001,2001,'1re édition','1re édition','9782842250300'),
(897,'Topologie, calcul différentiel et variable complexe — Cours et exercices','Calvage & Mounet','Calvage & Mounet',2007,2007,'1re édition','1re édition','9782916352039'),
(1647,'Exercices d''analyse : MP',NULL,'De Boeck Supérieur',NULL,2017,NULL,'1re édition','9782807306288'),
(1688,'Exercices d''algèbre et de probabilités : MP/MP*',NULL,'De Boeck Supérieur',NULL,2017,NULL,'1re édition','9782807306271'),
(1694,'Mathématiques pour le CAPES : probabilités',NULL,'De Boeck Supérieur',NULL,2021,NULL,'1re édition','9782807332898'),
(1695,'Probabilités pour la licence',NULL,'De Boeck Supérieur',NULL,2021,NULL,'1re édition','9782807332874'),
(1712,'44 problèmes olympiens de mathématiques : problèmes corrigés de la MPSI à l''agrégation',NULL,'Ellipses',NULL,NULL,NULL,NULL,'9782340054127'),
(1714,'Mathématiques pour le CAPES : algèbre et géométrie : cours complet avec 200 exercices et problèmes corrigés',NULL,'De Boeck Supérieur',NULL,2021,NULL,'1re édition','9782807332881'),
(1718,'Analyse pour la licence',NULL,'De Boeck Supérieur',NULL,NULL,NULL,NULL,NULL),
(1686,'Mathématiques pour l''agrégation : algèbre et géométrie','De Boeck Supérieur','De Boeck Supérieur',2021,2021,'2e édition','2e édition','9782807332201'),
(1715,'Mathématiques pour l''agrégation : algèbre et géométrie','De Boeck Supérieur','De Boeck Supérieur',2021,2021,'2e édition','2e édition','9782807332911');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1089 OR (SELECT count(*) FROM book_author)<>3363 OR NOT EXISTS(SELECT FROM book_author WHERE book_id=1686 AND author_id=810) THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM new_author n JOIN authors a ON lower(a.last_name)=lower(n.last_name) AND (lower(a.first_name)=lower(n.first_name) OR lower(left(a.first_name,1))=lower(left(n.first_name,1)))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
 IF EXISTS(SELECT FROM credit_review v LEFT JOIN book_record b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.expected_title OR b.unresolved_authors IS NOT NULL OR b.additional_authors OR EXISTS(SELECT FROM book_author a WHERE a.book_id=v.id))
 THEN RAISE EXCEPTION 'Credit target not blank or title mismatch'; END IF;
 IF EXISTS(SELECT FROM field_review v LEFT JOIN book_record b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.isbn IS NOT NULL OR b.publisher IS DISTINCT FROM v.old_publisher OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition)
 THEN RAISE EXCEPTION 'Field target precondition failed'; END IF;
 IF EXISTS(SELECT FROM field_review v JOIN book_record b ON b.book_id<>v.id WHERE v.new_isbn IS NOT NULL AND ((length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.new_isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.new_isbn,12)))) THEN RAISE EXCEPTION 'New ISBN equivalent to another record'; END IF;
 IF EXISTS(SELECT new_isbn FROM field_review WHERE new_isbn IS NOT NULL GROUP BY new_isbn HAVING count(*)>1) THEN RAISE EXCEPTION 'Duplicate proposed ISBN'; END IF;
 IF EXISTS(SELECT FROM field_review v WHERE v.new_isbn IS NOT NULL AND (v.new_isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.new_isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid proposed ISBN'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
DO $$
BEGIN
 IF EXISTS(SELECT FROM credit_review v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)<>1) THEN RAISE EXCEPTION 'Missing or ambiguous exact-name author authority'; END IF;
END $$;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM credit_review v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
INSERT INTO book_author(book_id,author_id,position) SELECT book_id,author_id,position FROM expected_credits;
UPDATE book_record b SET publisher=v.new_publisher,publication_year=v.new_year,edition_label=v.new_edition,isbn=v.new_isbn FROM field_review v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label'-'isbn') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label'-'isbn') OR (NOT EXISTS(SELECT FROM field_review v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue change'; END IF;
 IF EXISTS(SELECT FROM field_review v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_publisher OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition OR b.isbn IS DISTINCT FROM v.new_isbn) THEN RAISE EXCEPTION 'Field change not applied'; END IF;
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) OR (SELECT count(*) FROM authors)<>1092 THEN RAISE EXCEPTION 'Unexpected authority changes'; END IF;
 IF EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT book_id,author_id,position FROM expected_credits)) OR (SELECT count(*) FROM book_author)<>3374 THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM field_review) ORDER BY book_id;
ROLLBACK;
