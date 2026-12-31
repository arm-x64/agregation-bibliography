BEGIN;
CREATE TEMP TABLE targets(id bigint PRIMARY KEY,title text,credit text,publisher text,old_year int,new_year int,volume text,edition text,isbn text UNIQUE,new_credit text) ON COMMIT DROP;
INSERT INTO targets VALUES
(768,'Mathématiques supérieures et spéciales','Hervé LEHNING','Masson',NULL,NULL,'Tome 2 : Dérivation',NULL,NULL,'Hervé LEHNING; Daniel JAKUBOWICZ'),
(1624,'Cours d’analyse','Alain POMMELET','Ellipses',1997,1997,NULL,NULL,NULL,'Alain POMMELLET'),
(2452,'Cours de mathématiques supérieures et spéciales : tome 1','Hervé LEHNING','Masson',1985,1985,NULL,NULL,'9782225806681','Hervé LEHNING'),
(2453,'Cours de mathématiques supérieures et spéciales : tome 2','Hervé LEHNING','Masson',1985,1986,NULL,NULL,'9782225808760','Hervé LEHNING; Daniel JAKUBOWICZ'),
(2455,'Cours de mathématiques supérieures et spéciales : tome 4','Hervé LEHNING','Masson',1985,1986,NULL,NULL,'9782225808784','Hervé LEHNING'),
(2456,'Cours de mathématiques supérieures et spéciales : tome 5','Hervé LEHNING','Masson',1985,1988,NULL,NULL,'9782225812262','Hervé LEHNING'),
(2500,'Exercices de mathématiques avec solutions et rappels de cours : tome 2 : Analyse I','Michel SERFATI','Belin',1987,1987,NULL,'Nouvelle édition refondue','9782701110455','Maurice MESSERI'),
(3038,'Analyse fonctionnelle : Exercices corrigés','Gilles LACOMBE; Pascal MASSAT','Dunod',1999,1999,NULL,NULL,'9782100044474','Gilles LACOMBE; Pascal MASSAT');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1177 OR (SELECT count(*) FROM book_author)<>3728 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM targets v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.publisher OR b.publication_year IS DISTINCT FROM v.old_year OR b.volume IS DISTINCT FROM v.volume OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM targets v JOIN book_source s ON s.book_id=v.id JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id) WHERE v.isbn IS NOT NULL AND b.source_filename ~* 'rapport_2026-online|numerique|digital|ebook') THEN RAISE EXCEPTION 'Digital source must be investigated before print ISBN assignment'; END IF;
 IF EXISTS(SELECT FROM targets v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM targets v WHERE v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
 IF EXISTS(SELECT FROM authors WHERE upper(last_name)='MESSERI') OR (SELECT count(*) FROM authors WHERE (author_id,first_name,last_name) IN ((747,'Alain','POMMELET'),(748,'Alain','POMMELLET'),(875,'Michel','SERFATI'),(575,'Hervé','LEHNING'),(1039,'Daniel','JAKUBOWICZ')) AND suffix IS NULL)<>5 THEN RAISE EXCEPTION 'Author identity precondition failed'; END IF;
 IF (SELECT count(*) FROM book_author WHERE (book_id,author_id,position) IN ((1624,747,1),(2500,875,1),(2453,575,1),(768,575,1),(2780,1039,2)))<>5 OR EXISTS(SELECT FROM book_author WHERE author_id=747 AND book_id<>1624) THEN RAISE EXCEPTION 'Credit precondition failed'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) VALUES ('Maurice','MESSERI') RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT * FROM old_credits;
UPDATE expected_credits SET author_id=748 WHERE book_id=1624 AND author_id=747;
UPDATE expected_credits SET author_id=(SELECT author_id FROM inserted_authors) WHERE book_id=2500 AND author_id=875;
INSERT INTO expected_credits(book_id,author_id,position) VALUES (2453,1039,2),(768,1039,2);
UPDATE book_author SET author_id=748 WHERE book_id=1624 AND author_id=747;
UPDATE book_author SET author_id=(SELECT author_id FROM inserted_authors) WHERE book_id=2500 AND author_id=875;
INSERT INTO book_author(book_id,author_id,position) VALUES (2453,1039,2),(768,1039,2);
UPDATE book_record b SET isbn=v.isbn,publication_year=v.new_year,edition_label=v.edition FROM targets v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'isbn'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'isbn'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM targets v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM targets v JOIN book b ON b.book_id=v.id WHERE b.isbn IS DISTINCT FROM v.isbn OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.edition OR b.authors IS DISTINCT FROM v.new_credit) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected authority change'; END IF;
 IF (SELECT count(*) FROM book_author)<>3730 OR EXISTS(SELECT * FROM expected_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT * FROM book_author EXCEPT SELECT * FROM expected_credits) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM targets) ORDER BY book_id;
ROLLBACK;
