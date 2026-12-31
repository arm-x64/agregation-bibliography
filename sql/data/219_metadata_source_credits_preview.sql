BEGIN;
CREATE TEMP TABLE new_author(first_name text,last_name text,PRIMARY KEY(first_name,last_name)) ON COMMIT DROP;
INSERT INTO new_author VALUES
('Franck','ELLUL'),
('Daniel','FREDON'),
('François','COTTET-EMARD'),
('Matthieu','JOURNAULT'),
('Marie-Jeanne','LESOT'),
('Pascal','MANOURY'),
('Isabelle','MOUNIER'),
('Tobias','NIPKOW');
CREATE TEMP TABLE credit_review(id bigint,position int,first_name text,last_name text,expected_title text,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO credit_review VALUES
(1650,1,'Vincent','BECK','Objectif agrégation'),
(1650,2,'Jérôme','MALICK','Objectif agrégation'),
(1650,3,'Gabriel','PEYRÉ','Objectif agrégation'),
(1668,1,'François','COMBES','Algèbre et géométrie : mathématiques CAPES agrégation licence master'),
(1697,1,'Franck','ELLUL','Maths Licence : les 150 théorèmes d''analyse incontournables'),
(1713,1,'Daniel','FREDON','Mathématiques aide-mémoire : licence prépas CAPES : algèbre analyse géométrie probabilités'),
(1716,1,'François','COTTET-EMARD','Toutes les maths L1 L2 CAPES : algèbre et probabilités en 62 fiches'),
(1717,1,'François','COTTET-EMARD','Toutes les maths : analyse en 40 fiches : L1 L2 CAPES'),
(1819,1,'Danièle','BEAUQUIER','Éléments d’Algorithmique'),
(1819,2,'Jean','BERSTEL','Éléments d’Algorithmique'),
(1819,3,'Philippe','CHRÉTIENNE','Éléments d’Algorithmique'),
(1849,1,'Mathieu','JAUME','Logique pour l’informatique'),
(1849,2,'Matthieu','JOURNAULT','Logique pour l’informatique'),
(1849,3,'Marie-Jeanne','LESOT','Logique pour l’informatique'),
(1849,4,'Pascal','MANOURY','Logique pour l’informatique'),
(1849,5,'Isabelle','MOUNIER','Logique pour l’informatique'),
(1851,1,'René','CORI','Logique mathématique : cours et exercices corrigés'),
(1851,2,'Daniel','LASCAR','Logique mathématique : cours et exercices corrigés'),
(1852,1,'René','CORI','Logique mathématique : cours et exercices corrigés'),
(1852,2,'Daniel','LASCAR','Logique mathématique : cours et exercices corrigés'),
(1853,1,'René','DAVID','Introduction à la logique : théorie de la démonstration'),
(1853,2,'Karim','NOUR','Introduction à la logique : théorie de la démonstration'),
(1853,3,'Christophe','RAFFALLI','Introduction à la logique : théorie de la démonstration'),
(1877,1,'Franz','BAADER','Term rewriting and all that'),
(1877,2,'Tobias','NIPKOW','Term rewriting and all that'),
(2198,1,'Serge','FRANCINOU','Oraux X-ENS [FGN03]'),
(2198,2,'Hervé','GIANELLA','Oraux X-ENS [FGN03]'),
(2198,3,'Serge','NICOLAS','Oraux X-ENS [FGN03]'),
(2199,1,'Serge','FRANCINOU','Oraux X-ENS [FGN13b]'),
(2199,2,'Hervé','GIANELLA','Oraux X-ENS [FGN13b]'),
(2199,3,'Serge','NICOLAS','Oraux X-ENS [FGN13b]'),
(2200,1,'Serge','FRANCINOU','Oraux X-ENS [FGN14]'),
(2200,2,'Hervé','GIANELLA','Oraux X-ENS [FGN14]'),
(2200,3,'Serge','NICOLAS','Oraux X-ENS [FGN14]'),
(2201,1,'Serge','FRANCINOU','Oraux X-ENS [FGN12]'),
(2201,2,'Hervé','GIANELLA','Oraux X-ENS [FGN12]'),
(2201,3,'Serge','NICOLAS','Oraux X-ENS [FGN12]'),
(2202,1,'Serge','FRANCINOU','Oraux X-ENS [FGN18]'),
(2202,2,'Hervé','GIANELLA','Oraux X-ENS [FGN18]'),
(2202,3,'Serge','NICOLAS','Oraux X-ENS [FGN18]'),
(2203,1,'Serge','FRANCINOU','Oraux X-ENS [FGN09]'),
(2203,2,'Hervé','GIANELLA','Oraux X-ENS [FGN09]'),
(2203,3,'Serge','NICOLAS','Oraux X-ENS [FGN09]'),
(2204,1,'Serge','FRANCINOU','Oraux X-ENS [FGN13a]'),
(2204,2,'Hervé','GIANELLA','Oraux X-ENS [FGN13a]'),
(2204,3,'Serge','NICOLAS','Oraux X-ENS [FGN13a]');
CREATE TEMP TABLE field_review(id bigint PRIMARY KEY,title text,old_publisher text,new_publisher text,old_year int,new_year int,old_edition text,new_edition text,new_isbn text) ON COMMIT DROP;
INSERT INTO field_review VALUES
(1650,'Objectif agrégation',NULL,'H&K',NULL,NULL,NULL,NULL,NULL),
(1668,'Algèbre et géométrie : mathématiques CAPES agrégation licence master',NULL,'Bréal',NULL,NULL,NULL,NULL,NULL),
(1697,'Maths Licence : les 150 théorèmes d''analyse incontournables',NULL,'Dunod',NULL,2025,NULL,NULL,'9782100881895'),
(1713,'Mathématiques aide-mémoire : licence prépas CAPES : algèbre analyse géométrie probabilités',NULL,'Dunod',NULL,2021,NULL,'3e édition','9782100822980'),
(1716,'Toutes les maths L1 L2 CAPES : algèbre et probabilités en 62 fiches',NULL,'De Boeck Supérieur',NULL,2021,NULL,'1re édition','9782807334274'),
(1717,'Toutes les maths : analyse en 40 fiches : L1 L2 CAPES',NULL,'De Boeck Supérieur',NULL,2021,NULL,'1re édition','9782807334281'),
(1819,'Éléments d’Algorithmique',NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(1849,'Logique pour l’informatique',NULL,'Ellipses',NULL,2020,NULL,NULL,NULL),
(1851,'Logique mathématique : cours et exercices corrigés',NULL,'Dunod',2003,2003,'Tome 1','Tome 1','9782100054527'),
(1852,'Logique mathématique : cours et exercices corrigés',NULL,'Dunod',2020,2020,'Tome 2','Tome 2','9782100807703'),
(1853,'Introduction à la logique : théorie de la démonstration',NULL,'Dunod',NULL,NULL,NULL,NULL,NULL),
(1877,'Term rewriting and all that',NULL,'Cambridge University Press',NULL,NULL,NULL,NULL,NULL),
(2198,'Oraux X-ENS [FGN03]',NULL,'Cassini',NULL,NULL,NULL,NULL,NULL),
(2199,'Oraux X-ENS [FGN13b]',NULL,'Cassini',NULL,NULL,NULL,NULL,NULL),
(2200,'Oraux X-ENS [FGN14]',NULL,'Cassini',NULL,NULL,NULL,NULL,NULL),
(2201,'Oraux X-ENS [FGN12]',NULL,'Cassini',NULL,NULL,NULL,NULL,NULL),
(2202,'Oraux X-ENS [FGN18]',NULL,'Cassini',NULL,NULL,NULL,NULL,NULL),
(2203,'Oraux X-ENS [FGN09]',NULL,'Cassini',NULL,NULL,NULL,NULL,NULL),
(2204,'Oraux X-ENS [FGN13a]',NULL,'Cassini',NULL,NULL,NULL,NULL,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1092 OR (SELECT count(*) FROM book_author)<>3374 OR NOT EXISTS(SELECT FROM book_author WHERE book_id=1718 AND author_id=810) THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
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
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) OR (SELECT count(*) FROM authors)<>1100 THEN RAISE EXCEPTION 'Unexpected authority changes'; END IF;
 IF EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT book_id,author_id,position FROM expected_credits)) OR (SELECT count(*) FROM book_author)<>3420 THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM field_review) ORDER BY book_id;
ROLLBACK;
