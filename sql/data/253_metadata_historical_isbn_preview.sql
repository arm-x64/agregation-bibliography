BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(2444,'Précis de mathématiques : tome 4 : Mathématiques supérieures et spéciales','Daniel GUININ; François AUBONNET; Bernard JOPPIN','Bréal','Bréal',1993,1993,NULL,'3e édition','9782853946438'),
(2475,'Cours d''algèbre : Maîtrise de mathématiques','Julien QUERRÉ','Masson','Masson',1976,1976,NULL,NULL,'9782225441875'),
(2487,'Algorithmique numérique et Ada','Jean-Étienne ROMBALDI','Masson','Masson',1994,1994,NULL,NULL,'9782225843846'),
(2506,'Géométrie pour l''agrégation interne','Patrice TAUVEL','Masson','Masson',1997,1997,NULL,NULL,'9782225831140'),
(2548,'Mathématiques. Première année de DEUG','François ARIBAUD; Jacques VAUTHIER','ESKA','ESKA',1989,1989,NULL,'2e édition','9782869110205'),
(2560,'Algebra','Michael ARTIN','Prentice Hall','Prentice Hall',1991,1991,NULL,'1re édition',NULL),
(2620,'A concrete introduction to Higher Algebra','Lindsay N. CHILDS','Springer-Verlag','Springer-Verlag',1995,1995,NULL,'2e édition',NULL),
(2645,'L''intégrale','Paul DEHEUVELS','Que-sais-je? PUF','Que-sais-je? PUF',1986,1986,NULL,NULL,'9782130391739'),
(2696,'Méthodes modernes en géométrie','Jean FRESNEL','Hermann','Hermann',1996,1996,NULL,NULL,'9782705614379'),
(2720,'Les maths en tête, mathématiques pour M'' : Analyse','Xavier GOURDON','Ellipses','Ellipses',1998,1998,NULL,'1re édition','9782729844493'),
(2991,'Analyse 2, exercices. Agrégation de mathématiques','Stéfane FERMIGIER; Antoine CHAMBERT-LOIR','Dunod','Dunod',1999,1999,NULL,'2e édition','9782100045464'),
(2992,'Cours de mathématiques, tome 3 : Compléments d’analyse','Jean-Marie ARNAUDIÈS; Henri FRAYSSE','Dunod','Dunod',1989,1989,NULL,NULL,'9782040165253'),
(3014,'An introduction to chaotic dynamical systems','Robert L. DEVANEY','Addison-Wesley','Addison-Wesley',1989,1989,NULL,'2e édition','9780201130461'),
(3024,'Analyse mathématique I','Roger GODEMENT','Springer','Springer',1998,1998,NULL,NULL,'9783540632122');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1178 OR (SELECT count(*) FROM book_author)<>3730 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.isbn IS NOT NULL OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_source s ON s.book_id=v.id JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id) WHERE b.source_filename ~* 'rapport_2026-online|numerique|digital|ebook') THEN RAISE EXCEPTION 'Digital source must be investigated before print ISBN assignment'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
UPDATE book_record b SET isbn=v.isbn,publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'isbn'-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'isbn'-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
