BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(188,'Langages formels, Calculabilité et Complexité','Olivier CARTON','Vuibert'),
(206,'The art of computer programming','Donald E. KNUTH','Addison-Wesley'),
(207,'Algorithmique parallèle','Arnaud LEGRAND','Dunod'),
(209,'Algorithms from P to NP','Bernard M. E. MORET','Benjamin/Cummings'),
(211,'Optimisation combinatoire','Rasches','Hermès Science'),
(212,'Calculabilité complexité et approximation','Jean-François REY','Vuibert'),
(213,'Discrete and combinatorial mathmatics','Kenneth H. ROSEN','Springer'),
(216,'Les compilateurs','Reinhard WILHELM; Dieter MAURER','Masson'),
(218,'The formal semantics of programming langages','Glynn WINSKEL','MIT Press'),
(223,'Handbook of Automated Reasoning','Alan ROBINSON; Andrei VORONKOV','Elsevier; MIT Press'),
(224,'Logique, réduction, résolution','Michel DEMAZURE; René LALEMENT','Masson'),
(225,'An Introduction to the Analysis of Algorithms','Robert SEDGEWICK; Philippe FLAJOLET','Addison-Wesley'),
(226,'Flexible Pattern Matching in Strings','Gonzalo NAVARRO','Cambridge University Press'),
(229,'Logique et fondements de l''informatique','Michel DE ROUGEMONT; Richard LASSAIGNE','Hermès'),
(230,'The Design and Analysis of Algorithms','Dexter KOZEN','Springer'),
(231,'Invitation to Fixed Parameter Algorithms','Rolf NIEDERMEIER','Oxford University Press'),
(238,'Visual Complex Analysis','Tristan NEEDHAM','Oxford University Press'),
(243,'Quadratic and Hermitian Forms','Winfried SCHARLAU','Springer'),
(246,'Composition operators and classical function theory','Joel H. SHAPIRO','Springer');
CREATE TEMP TABLE roster(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position),UNIQUE(id,first_name,last_name)) ON COMMIT DROP;
INSERT INTO roster VALUES
(207,2,'Yves','ROBERT'),
(209,2,'Henry D.','SHAPIRO'),
(211,1,'Vangelis Th.','PASCHOS'),
(226,2,'Mathieu','RAFFINOT');
CREATE TEMP TABLE expected_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1184 OR (SELECT count(*) FROM book_author)<>3783 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF NOT EXISTS(SELECT FROM book_record WHERE book_id=211 AND unresolved_authors='Rasches' AND volume IS NULL AND subtitle IS NULL AND NOT additional_authors) OR EXISTS(SELECT FROM book_author WHERE book_id=211) OR NOT EXISTS(SELECT FROM book_record WHERE book_id=213 AND unresolved_authors IS NULL AND volume IS NULL AND subtitle IS NULL) OR (SELECT count(*) FROM book_author WHERE book_id=213)<>1 OR NOT EXISTS(SELECT FROM book_author WHERE book_id=213 AND author_id=813 AND position=1) OR NOT EXISTS(SELECT FROM authors WHERE author_id=813 AND first_name='Kenneth H.' AND last_name='ROSEN') OR NOT EXISTS(SELECT FROM authors WHERE author_id=814 AND first_name='Michael' AND last_name='ROSEN') THEN RAISE EXCEPTION 'Original document correction precondition failed'; END IF;
 IF EXISTS(SELECT FROM book_record WHERE book_id NOT IN (211,213) AND (title ILIKE '%Number Theory in Function Fields%' OR title ILIKE 'Optimisation combinatoire%')) THEN RAISE EXCEPTION 'Unexpected separate record for corrected identity'; END IF;
 IF EXISTS(SELECT FROM (VALUES(211,'Optimisation combinatoire','Rasches'),(213,'Discrete and combinatorial mathmatics','Rosen')) v(id,title,credit) WHERE (SELECT count(*) FROM book_source s JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id) WHERE s.book_id=v.id AND ib.source_filename='agreg-maths.fr__livres.csv' AND i.raw_data->>'title'=v.title AND i.raw_data->>'author'=v.credit)<>1 OR (SELECT count(*) FROM book_source WHERE book_id=v.id)<>1) THEN RAISE EXCEPTION 'Original source changed'; END IF;
 IF EXISTS(SELECT FROM roster v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
CREATE TEMP TABLE new_author ON COMMIT DROP AS SELECT DISTINCT v.first_name,v.last_name FROM roster v WHERE NOT EXISTS(SELECT FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL);
DO $$
BEGIN
 IF (SELECT count(*) FROM new_author)<>3 OR EXISTS(SELECT FROM new_author n JOIN authors a ON lower(translate(a.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇÍ','EEEEAAAIIOOUUUCI'))=lower(translate(n.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇÍ','EEEEAAAIIOOUUUCI')) AND lower(left(a.first_name,1))=lower(left(n.first_name,1)) AND NOT (n.first_name='Henry D.' AND n.last_name='SHAPIRO' AND a.author_id=882 AND a.first_name='Harold N.' AND a.last_name='SHAPIRO')) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name,first_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM roster v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>4 OR EXISTS(SELECT FROM new_credits n JOIN expected_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Credit identity/position mismatch'; END IF;
END $$;
UPDATE expected_books b SET publisher=v.new_pub FROM review_target v WHERE b.book_id=v.id;
UPDATE expected_books SET unresolved_authors=NULL,volume='1',subtitle='Concepts fondamentaux' WHERE book_id=211;
UPDATE expected_books SET title='Number Theory in Function Fields' WHERE book_id=213;
UPDATE expected_credits SET author_id=814 WHERE book_id=213 AND author_id=813 AND position=1;
INSERT INTO expected_credits SELECT * FROM new_credits;
UPDATE book_record b SET publisher=v.new_pub FROM review_target v WHERE b.book_id=v.id;
UPDATE book_record SET unresolved_authors=NULL,volume='1',subtitle='Concepts fondamentaux' WHERE book_id=211;
UPDATE book_record SET title='Number Theory in Function Fields' WHERE book_id=213;
UPDATE book_author SET author_id=814 WHERE book_id=213 AND author_id=813 AND position=1;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT * FROM expected_books EXCEPT SELECT * FROM book_record) OR EXISTS(SELECT * FROM book_record EXCEPT SELECT * FROM expected_books) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF (SELECT count(*) FROM authors)<>1187 OR EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected authority changes'; END IF;
 IF (SELECT count(*) FROM book_author)<>3787 OR EXISTS(SELECT * FROM expected_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT * FROM book_author EXCEPT SELECT * FROM expected_credits) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn,volume,subtitle FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
