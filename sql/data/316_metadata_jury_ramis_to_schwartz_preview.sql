BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(859,'Cours de Mathématiques spéciales','Edmond RAMIS; Claude DESCHAMPS; Jacques ODOUX','2- Algèbre et applications à la géométrie','Masson',NULL,NULL,'9782225634048','Masson'),
(864,'Exercices avec solutions','Edmond RAMIS; Claude DESCHAMPS; Jacques ODOUX','Analyse 1','Masson',NULL,NULL,'9782225800986','Masson'),
(865,'Exercices avec solutions','Edmond RAMIS; Claude DESCHAMPS; Jacques ODOUX','Analyse 2','Masson',NULL,NULL,'9782225805783','Masson'),
(869,'Les clefs pour l’X','Bernard RANDÉ; Franck TAÏEB',NULL,'Calvage Mounet',NULL,2009,'9782916352091','Calvage Mounet'),
(874,'Théorie asymptotique des processus aléatoires faiblement dépendants','Emmanuel RIO',NULL,'Springer RISLER J.-J..',NULL,NULL,'9783540659792','Springer'),
(880,'Thèmes pour l’agrégation de mathématiques algèbre et géométrie','Jean-Étienne ROMBALDI',NULL,'EDP Sciences',NULL,1999,NULL,'EDP Sciences'),
(881,'Interpolation et approximation Analyse pour l’agrégation- Cours et exercices résolus','Jean-Étienne ROMBALDI',NULL,'Vuibert',NULL,2005,NULL,'Vuibert'),
(887,'Algèbre linéaire. Cours et exercices','Henri ROUDIER',NULL,'Vuibert',NULL,2008,'9782711724857','Vuibert'),
(888,'Mathématiques et technologie','Christiane ROUSSEAU; Yvan SAINT-AUBIN',NULL,'Springer (Sumat)',NULL,NULL,'9780387692128','Springer (Sumat)'),
(890,'Systèmes dynamiques et méthodes de continuation : Applications en biologie et dynamique des populations','Jean ROUX',NULL,'Ellipses',NULL,2021,'9782340046207','Ellipses'),
(895,'Introduction à la Géométrie hyperbolique et aux surfaces de Riemann','Ricardo SA EARP; Éric TOUBIANA',NULL,'Cassini',NULL,NULL,'9782842250850','Cassini'),
(898,'Éléments de théorie des automates','Jacques SAKAROVITCH',NULL,'Vuibert',2003,2003,'9782711748075','Vuibert'),
(903,'Cours de calcul formel : Corps finis, systèmes polynomiaux- Applications','Philippe SAUX PICART; Éric RANNOU',NULL,'Ellipses',NULL,2002,'9782729810252','Ellipses'),
(908,'Analyse','Laurent SCHWARTZ','II Calcul différentiel et équations différentielles','Hermann',NULL,NULL,'9782705661625','Hermann');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3861 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS NOT NULL OR b.volume IS DISTINCT FROM v.old_volume) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
UPDATE book_record b SET publication_year=v.new_year,isbn=v.isbn,publisher=v.new_pub FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'isbn'-'publisher') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'isbn'-'publisher') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM v.new_pub) THEN RAISE EXCEPTION 'Target update failed'; END IF;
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

