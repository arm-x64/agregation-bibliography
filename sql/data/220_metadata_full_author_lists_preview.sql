BEGIN;
CREATE TEMP TABLE new_author(first_name text,last_name text,PRIMARY KEY(first_name,last_name)) ON COMMIT DROP;
INSERT INTO new_author VALUES
('François','PESSAUX'),
('Véronique','VIGUIÉ DONZEAU-GOUGE'),
('Stéphane','GROGNET'),
('Nathann','COHEN'),
('Thierry','DUMONT'),
('Laurent','FOUSSE'),
('Matthias','MEULIEN'),
('Marc','MEZZAROBBA'),
('Clément','PERNET'),
('Nicolas M.','THIÉRY');
CREATE TEMP TABLE credit_review(id bigint,position int,first_name text,last_name text,expected_title text,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO credit_review VALUES
(559,2,'Nathann','COHEN','Calcul mathématique avec SAGE'),
(559,3,'Guillaume','CONNAN','Calcul mathématique avec SAGE'),
(559,4,'Thierry','DUMONT','Calcul mathématique avec SAGE'),
(559,5,'Laurent','FOUSSE','Calcul mathématique avec SAGE'),
(559,6,'François','MALTEY','Calcul mathématique avec SAGE'),
(559,7,'Matthias','MEULIEN','Calcul mathématique avec SAGE'),
(559,8,'Marc','MEZZAROBBA','Calcul mathématique avec SAGE'),
(559,9,'Clément','PERNET','Calcul mathématique avec SAGE'),
(559,10,'Nicolas M.','THIÉRY','Calcul mathématique avec SAGE'),
(559,11,'Paul','ZIMMERMANN','Calcul mathématique avec SAGE'),
(972,2,'Nathann','COHEN','Calcul mathématique avec Sage'),
(972,3,'Guillaume','CONNAN','Calcul mathématique avec Sage'),
(972,4,'Thierry','DUMONT','Calcul mathématique avec Sage'),
(972,5,'Laurent','FOUSSE','Calcul mathématique avec Sage'),
(972,6,'François','MALTEY','Calcul mathématique avec Sage'),
(972,7,'Matthias','MEULIEN','Calcul mathématique avec Sage'),
(972,8,'Marc','MEZZAROBBA','Calcul mathématique avec Sage'),
(972,9,'Clément','PERNET','Calcul mathématique avec Sage'),
(972,10,'Nicolas M.','THIÉRY','Calcul mathématique avec Sage'),
(972,11,'Paul','ZIMMERMANN','Calcul mathématique avec Sage'),
(968,2,'Frédéric','CHYZAK','Algorithmes efficaces en calcul formel'),
(968,3,'Marc','GIUSTI','Algorithmes efficaces en calcul formel'),
(968,4,'Romain','LEBRETON','Algorithmes efficaces en calcul formel'),
(968,5,'Grégoire','LECERF','Algorithmes efficaces en calcul formel'),
(968,6,'Bruno','SALVY','Algorithmes efficaces en calcul formel'),
(968,7,'Éric','SCHOST','Algorithmes efficaces en calcul formel'),
(985,2,'Mathieu','JAUME','Concepts et sémantique des langages de programmation 1. Constructions fonctionnelles et impératives avec OCaml, Python, C et C++'),
(985,3,'François','PESSAUX','Concepts et sémantique des langages de programmation 1. Constructions fonctionnelles et impératives avec OCaml, Python, C et C++'),
(985,4,'Véronique','VIGUIÉ DONZEAU-GOUGE','Concepts et sémantique des langages de programmation 1. Constructions fonctionnelles et impératives avec OCaml, Python, C et C++'),
(1550,2,'Charles E.','LEISERSON','Algorithmique. 3ème'),
(1550,3,'Ronald L.','RIVEST','Algorithmique. 3ème'),
(1550,4,'Clifford','STEIN','Algorithmique. 3ème'),
(1929,1,'Dany-Jack','MERCIER','Annales 2013-B : 2 problèmes corrigés de la session 2013 avec rappel de cours'),
(1929,2,'Jean-Étienne','ROMBALDI','Annales 2013-B : 2 problèmes corrigés de la session 2013 avec rappel de cours'),
(2171,1,'Guillaume','CONNAN','Guide du calcul avec les logiciels libres'),
(2171,2,'Stéphane','GROGNET','Guide du calcul avec les logiciels libres'),
(2387,1,'Pierre','LE BARBENCHON','131 développements pour l''oral'),
(2387,2,'Didier','LESESVRE','131 développements pour l''oral'),
(2387,3,'Pierre','MONTAGNON','131 développements pour l''oral'),
(2387,4,'Théo','PIERRON','131 développements pour l''oral');
CREATE TEMP TABLE field_review(id bigint PRIMARY KEY,title text,old_publisher text,new_publisher text,old_year int,new_year int,old_edition text,new_edition text,new_isbn text) ON COMMIT DROP;
INSERT INTO field_review VALUES
(559,'Calcul mathématique avec SAGE','CreateSpace','CreateSpace',NULL,2013,NULL,NULL,NULL),
(972,'Calcul mathématique avec Sage','CreateSpace','CreateSpace',NULL,2013,NULL,NULL,NULL),
(955,'Ellipses Intégration, espaces de Hilbert et analyse de Fourier',NULL,'Ellipses',NULL,2018,NULL,NULL,'9782340024212'),
(968,'Algorithmes efficaces en calcul formel','HAL Inria','HAL Inria',NULL,2017,NULL,NULL,NULL),
(985,'Concepts et sémantique des langages de programmation 1. Constructions fonctionnelles et impératives avec OCaml, Python, C et C++','ISTE','ISTE',NULL,NULL,NULL,NULL,NULL),
(1550,'Algorithmique. 3ème','Dunod','Dunod',NULL,2010,NULL,'3e édition','9782100545261'),
(1929,'Annales 2013-B : 2 problèmes corrigés de la session 2013 avec rappel de cours',NULL,'Publibook',NULL,2013,NULL,NULL,'9782342009415'),
(2171,'Guide du calcul avec les logiciels libres','Dunod','Dunod',NULL,2008,NULL,NULL,NULL),
(2387,'131 développements pour l''oral',NULL,'Dunod',NULL,2020,NULL,NULL,NULL);
CREATE TEMP TABLE partial_review(id bigint PRIMARY KEY,first_author_id bigint,expected_title text) ON COMMIT DROP;
INSERT INTO partial_review VALUES
(559,168,'Calcul mathématique avec SAGE'),
(972,168,'Calcul mathématique avec Sage'),
(955,1002,'Ellipses Intégration, espaces de Hilbert et analyse de Fourier'),
(968,127,'Algorithmes efficaces en calcul formel'),
(985,448,'Concepts et sémantique des langages de programmation 1. Constructions fonctionnelles et impératives avec OCaml, Python, C et C++'),
(1550,226,'Algorithmique. 3ème');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1100 OR (SELECT count(*) FROM book_author)<>3420 OR NOT EXISTS(SELECT FROM book_author WHERE book_id=2198 AND author_id=360) THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM new_author n JOIN authors a ON lower(a.last_name)=lower(n.last_name) AND (lower(a.first_name)=lower(n.first_name) OR lower(left(a.first_name,1))=lower(left(n.first_name,1)))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
 IF EXISTS(SELECT FROM credit_review v LEFT JOIN book_record b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.expected_title OR b.unresolved_authors IS NOT NULL OR (b.additional_authors IS DISTINCT FROM EXISTS(SELECT FROM partial_review p WHERE p.id=v.id)) OR (NOT b.additional_authors AND EXISTS(SELECT FROM book_author a WHERE a.book_id=v.id)))
 THEN RAISE EXCEPTION 'Credit target not blank or title mismatch'; END IF;
 IF EXISTS(SELECT FROM partial_review p LEFT JOIN book_record b ON b.book_id=p.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM p.expected_title OR NOT b.additional_authors OR b.unresolved_authors IS NOT NULL OR (SELECT count(*) FROM book_author a WHERE a.book_id=p.id)<>1 OR NOT EXISTS(SELECT FROM book_author a WHERE a.book_id=p.id AND a.author_id=p.first_author_id AND a.position=1)) THEN RAISE EXCEPTION 'Partial credit precondition failed'; END IF;
 IF EXISTS(SELECT FROM field_review v LEFT JOIN book_record b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.isbn IS NOT NULL OR b.publisher IS DISTINCT FROM v.old_publisher OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition)
 THEN RAISE EXCEPTION 'Field target precondition failed'; END IF;
 IF EXISTS(SELECT FROM field_review v JOIN book_record b ON b.book_id<>v.id WHERE v.new_isbn IS NOT NULL AND ((length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.new_isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.new_isbn,12)))) THEN RAISE EXCEPTION 'New ISBN equivalent to another record'; END IF;
 IF EXISTS(SELECT new_isbn FROM field_review WHERE new_isbn IS NOT NULL GROUP BY new_isbn HAVING count(*)>1) THEN RAISE EXCEPTION 'Duplicate proposed ISBN'; END IF;
 IF EXISTS(SELECT FROM field_review v WHERE v.new_isbn IS NOT NULL AND (v.new_isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.new_isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid proposed ISBN'; END IF;
END $$;
DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM authors WHERE author_id=565 AND first_name='Rémi' AND last_name='LEBRETON' AND suffix IS NULL) OR EXISTS(SELECT FROM authors WHERE first_name='Romain' AND last_name='LEBRETON') OR (SELECT count(*) FROM book_author WHERE author_id=565)<>2 OR (SELECT count(*) FROM book_author a JOIN book_record b USING(book_id) WHERE a.author_id=565 AND a.book_id IN (1032,1110) AND a.position=4 AND b.title='Algorithmes efficaces en calcul formel')<>2 THEN RAISE EXCEPTION 'Lebreton authority precondition failed'; END IF;
END $$;
UPDATE authors SET first_name='Romain' WHERE author_id=565;
UPDATE old_authors SET first_name='Romain' WHERE author_id=565;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
DO $$
BEGIN
 IF EXISTS(SELECT FROM credit_review v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)<>1) THEN RAISE EXCEPTION 'Missing or ambiguous exact-name author authority'; END IF;
END $$;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM credit_review v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
INSERT INTO book_author(book_id,author_id,position) SELECT book_id,author_id,position FROM expected_credits;
UPDATE book_record SET additional_authors=false WHERE book_id IN (SELECT id FROM partial_review);
UPDATE book_record b SET publisher=v.new_publisher,publication_year=v.new_year,edition_label=v.new_edition,isbn=v.new_isbn FROM field_review v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label'-'isbn'-'additional_authors') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label'-'isbn'-'additional_authors') OR (NOT EXISTS(SELECT FROM field_review v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue change'; END IF;
 IF EXISTS(SELECT FROM old_books s JOIN book_record b USING(book_id) WHERE b.additional_authors IS DISTINCT FROM (s.additional_authors AND NOT EXISTS(SELECT FROM partial_review p WHERE p.id=b.book_id))) THEN RAISE EXCEPTION 'Unexpected partial flag change'; END IF;
 IF EXISTS(SELECT FROM field_review v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_publisher OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition OR b.isbn IS DISTINCT FROM v.new_isbn) THEN RAISE EXCEPTION 'Field change not applied'; END IF;
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) OR (SELECT count(*) FROM authors)<>1110 THEN RAISE EXCEPTION 'Unexpected authority changes'; END IF;
 IF EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT book_id,author_id,position FROM expected_credits)) OR (SELECT count(*) FROM book_author)<>3460 THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM field_review) ORDER BY book_id;
ROLLBACK;
