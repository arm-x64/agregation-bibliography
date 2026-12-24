BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(455,'Exercices corrigés de Mathématiques','Martin ANDLER; Jean-Daniel BLOCH; Bénédict MAILLIARD','Tome 1A- Topologie','Ellipses',NULL,'9782729802004'),
(456,'Exercices corrigés de Mathématiques','Martin ANDLER; Jean-Daniel BLOCH; Bénédict MAILLIARD','Tome 1B- Fonctions numériques','Ellipses',NULL,'9782729802097'),
(457,'Exercices corrigés de Mathématiques','Martin ANDLER; Jean-Daniel BLOCH; Bénédict MAILLIARD','Tome 2- Suites et séries numériques','Ellipses',NULL,'9782729886165'),
(458,'Exercices corrigés de Mathématiques','Martin ANDLER; Jean-Daniel BLOCH; Bénédict MAILLIARD','Tome 3- Analyse fonctionnelle','Ellipses',NULL,'9782729888473'),
(459,'Exercices corrigés de Mathématiques','Martin ANDLER; Jean-Daniel BLOCH; Bénédict MAILLIARD','Tome 5- Algèbre générale, polynômes','Ellipses',NULL,'9782729802042'),
(460,'Exercices corrigés de Mathématiques','Martin ANDLER; Jean-Daniel BLOCH; Bénédict MAILLIARD','Tome 6- Algèbre linéaire, première partie','Ellipses',NULL,'9782729802059'),
(461,'Exercices corrigés de Mathématiques','Martin ANDLER; Jean-Daniel BLOCH; Bénédict MAILLIARD','Tome 7- Algèbre linéaire, deuxième partie','Ellipses',NULL,'9782729802066'),
(465,'Groupes, Algèbres et Géométrie','Jean-Marie ARNAUDIÈS; José BERTIN','Tome I','Ellipses',1993,'9782729843083'),
(466,'Groupes, Algèbres et Géométrie','Jean-Marie ARNAUDIÈS; José BERTIN','Tome II','Ellipses',1995,'9782729845940'),
(484,'Analyse fonctionnelle appliquée','Jean-Pierre AUBIN','Tome 2','PUF',1987,'9782130392651'),
(490,'Algèbre','Bénédicte BASILI; Christian PESKINE',NULL,'Diderot, éditeur Arts',NULL,'9782841340002'),
(493,'Nouvel abrégé d’histoire des mathématiques','Jean BAUDET',NULL,'Vuibert',2002,'9782711753161'),
(496,'Promenade aléatoire','Michel BENAÏM; Nicole EL KAROUI',NULL,'Éditions de l’X',NULL,'9782730211680'),
(499,'Math L2, Cours complet avec 700 tests et exercices corrigés','Joël BENOIST; Hassan BOUALEM; Robert BROUZET; Alexandre CABOT; Marie-Line CHABANOL; Jacques FÉJOZ; Laurent LAZZARINI; Roger MANSUY; Laurent MESNAGER; Sihem MESNAGER; Denis PENNEQUIN; Alain YGER; Mohamed ZARRABI',NULL,'Pearson Education',2007,'9782744072253'),
(500,'Exercices de calcul intégral','Joël BENOIST; Alain SALINIER',NULL,'Dunod',2001,'9782100057412'),
(1145,'Groupes, algèbres et géométrie. Tome 1','Jean-Marie ARNAUDIÈS; José BERTIN',NULL,'Ellipses',1993,NULL),
(2549,'Groupes, algèbre et géométrie, tome 1','Jean-Marie ARNAUDIÈS; José BERTIN',NULL,'Ellipses',1993,NULL),
(2550,'Groupes, algèbre et géométrie, tome 2','Jean-Marie ARNAUDIÈS; José BERTIN',NULL,'Ellipses',1995,NULL),
(2561,'Analyse fonctionnelle appliquée, tome 1','Jean-Pierre AUBIN',NULL,'PUF',1987,NULL),
(2562,'Analyse fonctionnelle appliquée, tome 2','Jean-Pierre AUBIN',NULL,'PUF',1987,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3858 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.volume IS DISTINCT FROM v.old_volume) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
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
