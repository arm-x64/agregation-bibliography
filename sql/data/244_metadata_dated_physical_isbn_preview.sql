BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(464,'Mathématiques. Première année de DEUG','François ARIBAUD; Jacques VAUTHIER','ESKA','ESKA',1995,1995,NULL,'4e éd.','9782869112919'),
(468,'Exercices résolus d’algèbre bilinéaire et géométrie du cours de Mathématiques tome 4','Jean-Marie ARNAUDIÈS; Pierre DELEZOIDE; Henri FRAYSSE','Dunod','Dunod',1996,1996,NULL,NULL,'9782100031023'),
(486,'Arithmétique et cryptologie','Gilles BAILLY-MAÎTRE','Ellipses','Ellipses',2012,2012,NULL,NULL,'9782729874889'),
(589,'Probabilités et statistiques','Alain COMBROUZE','PUF','PUF',1993,1993,NULL,NULL,'9782130460299'),
(602,'Formes quadratiques et groupes classiques','René DEHEUVELS','PUF','PUF',1981,1981,'3e édition','3e édition','9782130372073'),
(616,'Calcul infinitésimal','Jean DIEUDONNÉ','Hermann','Hermann',1992,1992,NULL,'2e édition','9782705659073'),
(814,'Exercices corrigés de mathématiques spéciales Analyse : topologie et séries','Jacques MOISAN; André VERNOTTE','Ellipses','Ellipses',1991,1991,NULL,NULL,'9782729891688'),
(826,'Le théorème de Gödel','Ernest NAGEL; James R. NEWMAN; Kurt GÖDEL; Jean-Yves GIRARD','Seuil','Seuil',1989,1989,'Grand format','Grand format','9782020106528'),
(828,'Bases mathématiques du calcul des probabilités','Jacques NEVEU','Masson','Masson',1970,1970,'2e édition revue et corrigée','2e édition revue et corrigée','9782225617874'),
(1067,'Théorie algébrique des nombres','Pierre SAMUEL','Hermann','Hermann',1971,1971,'2e édition','2e édition','9782705655891'),
(1481,'Géométrie','Michèle AUDIN','EDP Sciences','EDP Sciences',2006,2006,NULL,NULL,'9782868838834'),
(2515,'Éléments d''analyse pour l''agrégation','Claude ZUILY; Hervé QUEFFÉLEC','Masson','Masson',1995,1995,NULL,NULL,'9782225848841'),
(3015,'Fourier Series and Integrals','Harry DYM; Henry P. MCKEAN','Academic Press','Academic Press',1972,1972,NULL,NULL,'9780122264504');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1177 OR (SELECT count(*) FROM book_author)<>3710 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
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
