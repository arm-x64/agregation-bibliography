BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,new_year int,new_pub text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1810,'Handbook of applied cryptography','Alfred J. MENEZES',NULL,NULL,'CRC Press',NULL,NULL),
(1814,'Mathématiques de l’informatique : cours et exercices corrigés','Patrick DEHORNOY',NULL,NULL,'Dunod',NULL,NULL),
(1816,'Les clefs pour l’info','Ismaël BELGHITI',NULL,2017,'Calvage & Mounet',NULL,NULL),
(1817,'Informatique pour tous en classes préparatoires aux grandes écoles : manuel d’algorithmique et programmation structurée avec Python','Benjamin WACK',NULL,2013,'Eyrolles',NULL,NULL),
(1818,'Cours et exercices d’informatique : classes préparatoires','Luc ALBERT; Paul GASTIN',NULL,NULL,NULL,NULL,NULL),
(1820,'Algorithmique : cours avec 957 exercices et 158 problèmes','Thomas H. CORMEN',NULL,NULL,'Dunod','4e édition',NULL),
(1826,'Programmation efficace : les 128 algorithmes qu’il faut avoir compris et codés en Python au cours de sa vie','Christoph DÜRR',NULL,NULL,'Ellipses',NULL,NULL),
(1827,'Apprendre à programmer avec OCaml - Algorithmes et structures de données','Sylvain CONCHON',NULL,NULL,'Eyrolles',NULL,NULL),
(1829,'Algorithmique du texte','Maxime CROCHEMORE',NULL,NULL,'Vuibert',NULL,NULL),
(1830,'Text algorithms','Maxime CROCHEMORE; Wojciech RYTTER',NULL,NULL,'Oxford University Press',NULL,NULL);
CREATE TEMP TABLE roster(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position),UNIQUE(id,first_name,last_name)) ON COMMIT DROP;
INSERT INTO roster VALUES
(1810,2,'Paul C.','VAN OORSCHOT'),(1810,3,'Scott A.','VANSTONE'),
(1816,2,'Roger','MANSUY'),(1816,3,'Jill-Jênn','VIE'),
(1817,2,'Sylvain','CONCHON'),(1817,3,'Judicaël','COURANT'),(1817,4,'Marc','DE FALCO'),(1817,5,'Gilles','DOWEK'),(1817,6,'Jean-Christophe','FILLIÂTRE'),(1817,7,'Stéphane','GONNORD'),
(1818,3,'Bruno','PETAZZONI'),(1818,4,'Antoine','PETIT'),(1818,5,'Nicolas','PUECH'),(1818,6,'Pascal','WEIL'),
(1820,2,'Charles E.','LEISERSON'),(1820,3,'Ronald L.','RIVEST'),(1820,4,'Clifford','STEIN'),
(1826,2,'Jill-Jênn','VIE'),(1827,2,'Jean-Christophe','FILLIÂTRE'),
(1829,2,'Christophe','HANCART'),(1829,3,'Thierry','LECROQ');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1191 OR (SELECT count(*) FROM book_author)<>3814 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM CASE WHEN v.id=1820 THEN '4e édition' ELSE NULL END OR b.isbn IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
 IF EXISTS(SELECT FROM roster v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
CREATE TEMP TABLE new_author ON COMMIT DROP AS SELECT DISTINCT v.first_name,v.last_name FROM roster v WHERE NOT EXISTS(SELECT FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL);
DO $$
BEGIN
 IF (SELECT count(*) FROM new_author)<>4 OR EXISTS(SELECT FROM new_author n JOIN authors a ON lower(translate(a.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇÍ','EEEEAAAIIOOUUUCI'))=lower(translate(n.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇÍ','EEEEAAAIIOOUUUCI')) AND lower(left(a.first_name,1))=lower(left(n.first_name,1))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name,first_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM roster v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>21 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Credit identity/position mismatch'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition,isbn=v.isbn FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'isbn'-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'isbn'-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM authors)<>1195 OR EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected author changes'; END IF;
 IF (SELECT count(*) FROM book_author)<>3835 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
