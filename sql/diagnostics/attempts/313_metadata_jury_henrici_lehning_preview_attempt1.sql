BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(717,'Applied and Computational Complex Analysis','Peter HENRICI','Volume 1','Wiley Interscience',NULL,1974,NULL),
(718,'Applied and Computational Complex Analysis','Peter HENRICI','Volume 2','Wiley Interscience',NULL,1977,NULL),
(719,'Applied and Computational Complex Analysis','Peter HENRICI','Volume 3','Wiley Interscience',NULL,1986,NULL),
(724,'Analyse mathématique : cours et exercices','Christian HOUZEL',NULL,'Belin',NULL,NULL,'9782701119649'),
(725,'Calcul scientifique T1','John HUBBARD; Florence HUBERT',NULL,'Vuibert',NULL,2006,'9782711771486'),
(726,'Calcul scientifique T2','John HUBBARD; Florence HUBERT',NULL,'Vuibert',NULL,2006,'9782711771493'),
(750,'Combinatorics : the Rota way','Joseph P. S. KUNG; Gian-Carlo ROTA; Catherine H. YAN',NULL,'Cambridge',NULL,2009,NULL),
(751,'Mesures, intégration et transformée de Fourier des fonctions','El Haj LAAMRI',NULL,'Dunod',NULL,2001,'9782100057009'),
(753,'Algèbre linéaire','Serge LANG','Tome 1','InterEditions',NULL,1976,NULL),
(754,'Algèbre linéaire','Serge LANG','Tome 2','InterEditions',NULL,1976,'9782729600020'),
(763,'Exercices corrigés de probabilités','Christian LEBOEUF; Jean GUÉGAND; Jean-Louis ROQUE; Patrick LANDRY',NULL,'Ellipses',NULL,NULL,'9782729887292'),
(767,'Mathématiques supérieures et spéciales','Hervé LEHNING','Tome 1 : Topologie','Masson',NULL,1985,'9782225806681'),
(768,'Mathématiques supérieures et spéciales','Hervé LEHNING; Daniel JAKUBOWICZ','Tome 2 : Dérivation','Masson',NULL,NULL,'9782225808760'),
(769,'Mathématiques supérieures et spéciales','Hervé LEHNING','Tome 3 : Intégration et sommation','Masson',NULL,1985,'9782225806797'),
(770,'Mathématiques supérieures et spéciales','Hervé LEHNING','Tome 4 : Analyse en dimension finie','Masson',NULL,NULL,'9782225808784'),
(771,'Mathématiques supérieures et spéciales','Hervé LEHNING','Tome 5 : Analyse fonctionnelle','Masson',NULL,1988,'9782225812262'),
(772,'Exercices corrigés de mathématiques posés aux oraux X-ENS','Éric LEICHTNAM; Xavier SCHAUER','Tome I- Algèbre 1','Ellipses',NULL,NULL,'9782729888336'),
(773,'Exercices corrigés de mathématiques posés aux oraux X-ENS','Éric LEICHTNAM; Xavier SCHAUER','Tome 2- Algèbre et géométrie','Ellipses',NULL,NULL,'9782729888343'),
(774,'Exercices corrigés de mathématiques posés aux oraux X-ENS','Éric LEICHTNAM; Xavier SCHAUER','Tome 3- Analyse 1','Ellipses',NULL,NULL,'9782729801533'),
(775,'Exercices corrigés de mathématiques posés aux oraux X-ENS','Éric LEICHTNAM; Xavier SCHAUER','Tome 4- Analyse 2','Ellipses',NULL,NULL,'9782729888350');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3859 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS NOT NULL OR b.volume IS DISTINCT FROM v.old_volume) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
UPDATE book_record b SET publication_year=v.new_year,isbn=v.isbn FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'isbn') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'isbn') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.isbn IS DISTINCT FROM v.isbn) THEN RAISE EXCEPTION 'Target update failed'; END IF;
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
