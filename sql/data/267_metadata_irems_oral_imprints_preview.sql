BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,old_edition text,new_pub text,isbn text UNIQUE,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1940,'L’oral en poche : agrégation interne de mathématiques','Jean FRANCHINI; Jean-Claude JACQUENS',2025,'2e édition','Ellipses',NULL,'2e édition'),
(1941,'33 leçons d’algèbre pour l’agrégation interne de mathématiques, oral 1','Guillaume PRUNEAU',2025,NULL,'Cépaduès',NULL,NULL),
(1942,'33 leçons d’analyse pour l’agrégation interne de mathématiques, oral 1','Guillaume PRUNEAU',2025,NULL,'Cépaduès',NULL,NULL),
(1943,'51 leçons pour la première épreuve orale d’exposé : agrégation interne-CAERPA, mathématiques','Jamal KARMATI; Sévan POLTEAU',2020,NULL,'Dunod',NULL,NULL),
(1945,'Leçons pour l’agrégation de mathématiques : préparation à l’oral','Maximilien DREVETON; Joachim LHABOUZ',2019,NULL,'Ellipses',NULL,NULL),
(1946,'L’oral à l’agrégation de mathématiques : une sélection de développements','Lucas ISENMANN; Timothée PECATTE',2019,NULL,'Ellipses',NULL,NULL),
(1947,'Leçons d’oral pour l’agrégation de mathématiques : première épreuve, les exposés','Jean-Étienne ROMBALDI',2019,NULL,'De Boeck Supérieur','9782807321533','1re édition'),
(1949,'Analyse pour l’agrégation de mathématiques : 40 développements','Julien BERNIS; Laurent BERNIS',2018,NULL,'Ellipses',NULL,NULL),
(1950,'70 développements possibles pour l’agrégation de mathématiques','Florian LAVIGNE',2018,NULL,'Ellipses','9782340024205',NULL),
(1951,'Agrégation interne de mathématiques : leçons de la seconde épreuve orale','Pierre MEUNIER',2018,NULL,'Cépaduès',NULL,NULL),
(1952,'Exercices de mathématiques pour l’agrégation interne : épreuve orale d’exemples et d’exercices','Marcin PULKOWSKI; Pierre MONTAGNON',2018,NULL,'Ellipses','9782340025721',NULL),
(1953,'Agrégation interne : leçons de la seconde épreuve orale, tome 2','Pierre MEUNIER',2018,NULL,'Cépaduès',NULL,NULL),
(1954,'66 leçons pour l’agrégation de mathématiques : avec 10 fiches de synthèse','Mathieu KIEFFER',2017,NULL,'Ellipses','9782340017870',NULL),
(1955,'Épreuve orale d’exemples et d’exercices : CAERPA, agrégation interne, mathématiques','Hassina KETRANE; Laëtitia ELINEAU',2016,NULL,'Dunod',NULL,NULL),
(1956,'Agrégation de mathématiques, épreuve orale : 68 thèmes pour se préparer efficacement','Ivan NOURDIN',2006,NULL,'Dunod',NULL,NULL),
(1957,'Leçons d’analyse, probabilités, algèbre et géométrie : agrégation de mathématiques','Ivan NOURDIN',2001,NULL,'Dunod',NULL,NULL),
(1958,'Leçons d’algèbre : préparation à l’oral de l’agrégation','Karine MADÈRE',1998,NULL,'Ellipses',NULL,NULL),
(1959,'Agrégation interne de mathématiques : exercices d’oral corrigés et commentés 2','Pierre MEUNIER',1998,NULL,'PUF',NULL,NULL),
(1960,'Développements d’analyse : préparation à l’oral de l’agrégation','Karine MADÈRE',1997,NULL,'Ellipses',NULL,NULL),
(1961,'Leçons d’analyse : préparation à l’oral de l’agrégation','Karine MADÈRE',1997,NULL,'Ellipses',NULL,NULL),
(1962,'Agrégation interne de mathématiques : exercices d’oral corrigés et commentés','Pierre MEUNIER',1997,NULL,'PUF',NULL,NULL),
(1963,'La leçon de géométrie à l’oral de l’agrégation','André AVEZ',1992,NULL,'Masson',NULL,NULL),
(2495,'Cours élémentaire d''algèbre linéaire sous forme d''exercices','Robert ROLLAND',1997,NULL,'IREM d''Aix-Marseille',NULL,'2e édition'),
(2513,'L''essentiel du programme de l''agrégation de mathématiques : Algèbre et analyse','Xavier CHARVET',2019,NULL,'Ellipses',NULL,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1181 OR (SELECT count(*) FROM book_author)<>3762 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND NOT EXISTS(SELECT FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id=v.id AND coalesce(i.raw_data->>'cote','')<>'')) THEN RAISE EXCEPTION 'Library cote provenance missing'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,isbn=v.isbn,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'isbn'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'isbn'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.isbn IS DISTINCT FROM v.isbn OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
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
