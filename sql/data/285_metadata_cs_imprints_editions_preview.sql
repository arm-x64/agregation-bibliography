BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,new_year int,new_pub text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1825,'Géométrie algébrique','Jean-Daniel BOISSONNAT; Mariette YVINEC',NULL,NULL,'Ediscience',NULL,NULL),
(1832,'Théorie des graphes et applications : avec exercices et problèmes','Jean-Claude FOURNIER',NULL,NULL,'Hermès',NULL,NULL),
(1839,'Eléments de théorie des automates','Jacques SAKAROVITCH',NULL,NULL,'Vuibert',NULL,NULL),
(1840,'Théorie des langages et des automates','Jean-Michel AUTEBERT',NULL,NULL,'Masson',NULL,NULL),
(1841,'Langages algébriques','Jean-Michel AUTEBERT',NULL,NULL,'Masson',NULL,NULL),
(1842,'Calculabilité et décidabilité : une introduction','Jean-Michel AUTEBERT',NULL,NULL,'Masson',NULL,NULL),
(1843,'Introduction à la calculabilité','Pierre WOLPER',NULL,2006,'Dunod','3e édition',NULL),
(1848,'Introduction to the theory of computation','Michael SIPSER',NULL,2013,'Cengage Learning','3rd edition',NULL),
(1850,'Logique, réduction, résolution','René LALEMENT',NULL,NULL,'Masson',NULL,NULL),
(1854,'Proof Theory and Automated Deduction','Jean GOUBAULT-LARRECQ',NULL,NULL,NULL,NULL,NULL),
(1855,'Logique et complexité','Richard LASSAIGNE',NULL,NULL,NULL,'Édition anglaise mentionnée : 2004',NULL),
(1856,'Compilation : analyse lexicale et syntaxique : du texte à sa structure en informatique','Romain LEGENDRE; François SCHWARZENTRUBER',NULL,NULL,'Ellipses',NULL,NULL),
(1858,'(The) lambda calculus : its syntax and semantics','Henk BARENDREGT',NULL,NULL,'North-Holland',NULL,NULL),
(1859,'Logique et fondements de l’informatique : logique du 1er ordre, calculabilité et lambda-calcul','Richard LASSAIGNE',NULL,NULL,'Hermès',NULL,NULL),
(1860,'The formal semantics of programming languages : an introduction','Glynn WINSKEL',NULL,NULL,'MIT Press',NULL,NULL),
(1861,'The Foundations of Databases','Serge ABITEBOUL',NULL,NULL,'Addison-Wesley',NULL,NULL),
(1862,'Bases de données','Georges GARDARIN',NULL,2003,'Eyrolles','Édition recommandée : 2003',NULL),
(1867,'(Les) métamorphoses du calcul : une étonnante histoire de mathématiques','Gilles DOWEK',NULL,NULL,'Le Pommier',NULL,NULL),
(1868,'Le temps des algorithmes, par Serge Abiteboul et Gilles Dowek','Serge ABITEBOUL; Gilles DOWEK',NULL,NULL,'Le Pommier',NULL,NULL),
(1869,'Le bot qui murmurait à l’oreille de la vieille dame : et autres nouvelles numériques','Serge ABITEBOUL',NULL,NULL,'Le Pommier',NULL,NULL),
(1870,'Au coeur des réseaux : des sciences aux citoyens','Fabien TARISSAN',NULL,NULL,'Le Pommier',NULL,NULL),
(1871,'Introduction aux systèmes informatiques : architectures, composants, mise en œuvre','Jacques LONCHAMP',NULL,NULL,'Dunod',NULL,NULL),
(1872,'Architecture des ordinateurs','Jean-Jacques SCHWARZ',NULL,NULL,'Eyrolles',NULL,NULL),
(1873,'Architecture des machines et des systèmes informatiques','Alain CAZES; Joëlle DELACROIX',NULL,NULL,'Dunod',NULL,NULL);
CREATE TEMP TABLE roster(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position),UNIQUE(id,first_name,last_name)) ON COMMIT DROP;
INSERT INTO roster VALUES
(1854,2,'Ian','MACKIE'),(1855,2,'Michel','DE ROUGEMONT'),(1859,2,'Michel','DE ROUGEMONT'),(1861,2,'Richard','HULL'),(1861,3,'Victor','VIANU');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1195 OR (SELECT count(*) FROM book_author)<>3835 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM CASE v.id WHEN 1843 THEN 'Dernière édition indiquée : 2006' WHEN 1848 THEN 'Dernière édition indiquée : 2013' WHEN 1855 THEN 'Édition anglaise mentionnée : 2004' WHEN 1862 THEN 'Édition recommandée : 2003' ELSE NULL END OR b.isbn IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
 IF EXISTS(SELECT FROM roster v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
CREATE TEMP TABLE new_author ON COMMIT DROP AS SELECT DISTINCT v.first_name,v.last_name FROM roster v WHERE NOT EXISTS(SELECT FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL);
DO $$
BEGIN
 IF (SELECT count(*) FROM new_author)<>2 OR EXISTS(SELECT FROM new_author n JOIN authors a ON lower(translate(a.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇÍ','EEEEAAAIIOOUUUCI'))=lower(translate(n.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇÍ','EEEEAAAIIOOUUUCI')) AND lower(left(a.first_name,1))=lower(left(n.first_name,1))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name,first_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM roster v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>5 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Credit identity/position mismatch'; END IF;
END $$;
UPDATE book_record b SET title=CASE WHEN v.id=1825 THEN 'Géométrie algorithmique' ELSE b.title END,publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition,isbn=v.isbn FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'isbn'-'publisher'-'publication_year'-'edition_label'-'title') IS DISTINCT FROM (to_jsonb(b)-'isbn'-'publisher'-'publication_year'-'edition_label'-'title') OR (s.book_id<>1825 AND s.title IS DISTINCT FROM b.title) OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.title IS DISTINCT FROM CASE WHEN v.id=1825 THEN 'Géométrie algorithmique' ELSE v.title END OR b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM authors)<>1197 OR EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected author changes'; END IF;
 IF (SELECT count(*) FROM book_author)<>3840 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
