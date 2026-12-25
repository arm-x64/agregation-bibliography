BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(816,'Cours de mathématiques','Jean-Marie MONIER','Analyse 2 MPSI, PCSI, PTSI','Dunod',NULL,1996,'9782100030767'),
(817,'Cours de mathématiques','Jean-Marie MONIER','Analyse 3 MP, PSI, PC, PT','Dunod',NULL,1997,'9782100033669'),
(818,'Cours de mathématiques','Jean-Marie MONIER','Analyse 4 MP, PSI, PC, PT','Dunod',NULL,1997,'9782100034666'),
(819,'Cours de mathématiques','Jean-Marie MONIER','Algèbre 1 MPSI, PCSI, PTSI','Dunod',NULL,NULL,'9782100029747'),
(820,'Cours de mathématiques','Jean-Marie MONIER','Algèbre 2 MP, PSI, PC, PT','Dunod',NULL,1997,'9782100033126'),
(823,'Cours de mathématiques','Jean-Marie MONIER','Exercice d’algèbre et géométrie MP','Dunod',NULL,2001,'9782100059775'),
(824,'Le défi algébrique','Claude MUTAFIAN','Tome 1','Vuibert',NULL,1975,'9782711721412'),
(825,'Le défi algébrique','Claude MUTAFIAN','Tome 2','Vuibert',NULL,1976,'9782711721429'),
(829,'Martingales à temps discret','Jacques NEVEU',NULL,'Masson',NULL,1972,NULL),
(830,'Irrational numbers','Ivan NIVEN',NULL,'Mathematical Association',NULL,1956,NULL),
(832,'Computational geometry in C (second edition)','Joseph O’ROURKE',NULL,'Cambridge',NULL,1998,NULL),
(834,'Exercice d’Algèbre','Pascal ORTIZ',NULL,'Ellipses',NULL,2004,'9782729818579'),
(837,'Geometry- A comprehensive course','Daniel PEDOE',NULL,'Dover',1988,1988,'9780486658124'),
(842,'A=B','Marko PETROVŠEK; Herbert S. WILF; Doron ZEILBERGER',NULL,'A.K. Peters',NULL,1996,'9781568810638'),
(843,'Computational molecular biology- an algorithmic approach','Pavel PEVZNER',NULL,'MIT press',NULL,2000,NULL),
(845,'SZEGŐ G. Problems and Theorems in Analysis','George PÓLYA','Volume I','Springer Verlag',NULL,NULL,'9783540636403'),
(846,'SZEGŐ G. Problems and Theorems in Analysis','George PÓLYA','Volume II','Springer Verlag',NULL,NULL,'9783540636861'),
(849,'Problèmes et théorèmes d’algèbre linéaires','Victor V. PRASOLOV',NULL,'Cassini',2007,2007,'9782842250676');
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE roster ON COMMIT DROP AS
SELECT v.id, a.author_id, 2::int AS position FROM (VALUES (845::bigint,2848::bigint),(846::bigint,2849::bigint)) AS v(id,witness) JOIN book_author ba ON ba.book_id=v.witness JOIN authors a USING(author_id) WHERE a.first_name='Gábor' AND a.last_name='SZEGŐ' AND a.suffix IS NULL;
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3859 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS NOT NULL OR b.volume IS DISTINCT FROM v.old_volume) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
DO $$
BEGIN
 IF (SELECT count(*) FROM roster)<>2 OR (SELECT count(DISTINCT id) FROM roster)<>2 OR EXISTS(SELECT FROM roster r JOIN old_credits o ON o.book_id=r.id AND (o.author_id=r.author_id OR o.position=r.position)) THEN RAISE EXCEPTION 'Roster authority or position mismatch'; END IF;
END $$;
UPDATE book_record b SET publication_year=v.new_year,isbn=v.isbn,title=CASE WHEN b.book_id IN (845,846) THEN 'Problems and Theorems in Analysis' ELSE b.title END FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT id,author_id,position FROM roster;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'isbn'-'title') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'isbn'-'title') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.isbn IS DISTINCT FROM v.isbn OR b.title IS DISTINCT FROM CASE WHEN b.book_id IN (845,846) THEN 'Problems and Theorems in Analysis' ELSE v.title END) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3861 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT id,author_id,position FROM roster)) OR EXISTS(SELECT id,author_id,position FROM roster EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF (SELECT count(*) FROM book WHERE book_id IN (845,846) AND authors='George PÓLYA; Gábor SZEGŐ')<>2 THEN RAISE EXCEPTION 'Unexpected roster'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
