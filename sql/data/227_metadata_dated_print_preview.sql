BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text NOT NULL UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(833,'Differential Geometry and Its Applications','John OPREA','Prentice hall','Prentice hall',1997,1997,'1re édition','1re édition','9780133407389'),
(937,'Cours d’Analyse Mathématique de l’Agrégation','Jacques VAUTHIER; Jean-Jacques PRAT','Masson','Masson',1994,1994,'2e édition','2e édition','9782225844508'),
(1030,'Mathematical Statistics: Basic Ideas and Selected Topics','Peter J. BICKEL; Kjell A. DOKSUM','Prentice Hall','Prentice Hall',1977,1977,'1re édition','1re édition','9780135641477'),
(1049,'Modern computer algebra','Joachim VON ZUR GATHEN; Jürgen GERHARD','Cambridge University Press','Cambridge University Press',2003,2003,'2nd edition','2nd edition','9780521826464'),
(1086,'Generatingfunctionology','Herbert S. WILF','Academic Press','Academic Press',1994,1994,'2e édition','2e édition','9780127519562'),
(1464,'Éléments d’analyse et d’algèbre','Pierre COLMEZ','Les éditions de l’École Polytechnique','Les éditions de l’École Polytechnique',2011,2011,'2e édition','2e édition','9782730215879'),
(1487,'Théorie de l’intégration','Marc BRIANE; Gilles PAGÈS','Vuibert','Vuibert',2015,2015,'6e édition','6e édition','9782311402261'),
(1513,'Algèbre','Serge LANG','Dunod','Dunod',2014,2014,'3e édition','3e édition','9782100720040'),
(1615,'Algèbre linéaire','Joseph GRIFONE','Cépaduès','Cépaduès',2011,2011,'4e édition','4e édition','9782854289626'),
(2220,'Probability and Measure','Patrick BILLINGSLEY','Wiley','Wiley',1995,1995,'3rd edition','3rd edition','9780471007104'),
(3037,'Cours de mathématiques, tome 2 : Analyse','Jacqueline LELONG-FERRAND; Jean-Marie ARNAUDIÈS','Dunod','Dunod',1977,1977,'4e édition','4e édition','9782040071356');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1144 OR (SELECT count(*) FROM book_author)<>3531 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.isbn IS NOT NULL OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_source s ON s.book_id=v.id JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id) WHERE b.source_filename LIKE '%rapport_2026-online.csv') THEN RAISE EXCEPTION 'Digital source must be investigated before print ISBN assignment'; END IF;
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
