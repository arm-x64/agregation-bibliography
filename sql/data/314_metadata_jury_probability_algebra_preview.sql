BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(778,'exercices résolus d’analyse','Jacqueline LELONG-FERRAND',NULL,'Dunod',NULL,1977,'9782040089955'),
(780,'Les rudiments du calcul stochastique','Sabin LESSARD',NULL,'Ellipses',NULL,2023,'9782340077720'),
(783,'Maths en pratiques','François LIRET',NULL,'Dunod',NULL,2006,'9782100496297'),
(789,'Problèmes d’analyse réelle','Boris M. MAKAROV; Maria G. GOLUZINA; Andreï A. LODKIN; Anatolii N. PODKORYTOV',NULL,'Cassini',2010,2010,'9782842251246'),
(790,'Les groupes finis et leurs représentations complexes','Marie-Paule MALLIAVIN',NULL,'Masson',NULL,1981,'9782225699719'),
(796,'Analyse L3','Jean-Pierre MARCO; Hakim BOUMAZA; Benjamin COLLAS; Stéphane COLLION; Marie DELLINGER; Zoé FAGET; Laurent LAZZARINI; Florent SCHAFFHAUSER',NULL,'Pearson',NULL,2009,NULL),
(797,'Fonctions d’une variable réelle','Henri MASCART; Marius STOKA','Tome 2 : Exercices et corrigés','PUF',NULL,1986,NULL),
(798,'Fonctions d’une variable réelle','Henri MASCART; Marius STOKA','Tome 3 : Exercices et corrigés','PUF',NULL,1987,NULL),
(800,'Analyse fonctionnelle, Exercices et problèmes corrigés','Bertrand MAURY',NULL,'Ellipses',NULL,2004,'9782729819255'),
(803,'Nombres et algèbre','Jean-Yves MÉRINDOL',NULL,'EDP Sciences',2006,2006,'9782868838209'),
(805,'Probabilités : dix leçons d’introduction. École Polytechnique','Michel MÉTIVIER',NULL,'Ellipses',NULL,1987,'9782729887162'),
(806,'Agrégation interne de Mathématiques Exercices d’oral corrigés et commentés','Pierre MEUNIER','Tome 2','PUF',NULL,1998,'9782130489801'),
(807,'Agrégation interne de Mathématiques Exercices d’oral corrigés et commentés','Pierre MEUNIER','Tome 3','PUF',NULL,1998,'9782130496366'),
(808,'Algèbre avec applications à l’algorithmique et à la cryptographie','Pierre MEUNIER',NULL,'Ellipses',NULL,2010,'9782729852184'),
(811,'Éléments de géométrie : action de groupes','Rached MNEIMNÉ',NULL,'Cassini',NULL,1997,'9782842250034'),
(812,'Réduction des endomorphismes','Rached MNEIMNÉ',NULL,'Calvage & Mounet',2006,2006,'9782916352015');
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
