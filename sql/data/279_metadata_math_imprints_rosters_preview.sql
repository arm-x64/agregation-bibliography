BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_edition text,new_pub text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1178,'Exercices d''analyse numérique matricielle et à l''optimisation avec solutions','Philippe G. CIARLET',NULL,NULL,NULL,NULL),
(1235,'Intégration','André GRAMAIN',NULL,'Hermann',NULL,NULL),
(1238,'Probability and Random Processes','Geoffrey GRIMMETT; David STIRZAKER','3','Oxford University Press',2001,'3rd edition'),
(1239,'One Thousand Exercises in Probability','Geoffrey GRIMMETT; David STIRZAKER',NULL,'Oxford University Press',NULL,NULL),
(1240,'Suites, séries, intégrales. Cours et exercices corrigés','Sylvie GUERRE-DELABRIÈRE',NULL,'Ellipses',2009,NULL),
(1243,'Real and Abstract Analysis','Edwin HEWITT; Karl STROMBERG',NULL,'Springer',NULL,NULL),
(1245,'Methods of Algebraic Geometry. Tome 1','William Vallance Douglas HODGE; Daniel PEDOE',NULL,'Cambridge University Press',NULL,NULL),
(1247,'Calcul scientifique. Tome 1 : Équations algébriques, traitement du signal et géométrie effective','Florence HUBERT; John HUBBARD',NULL,'Vuibert',NULL,NULL),
(1248,'Calcul scientifique. Tome 2 : Équations différentielles et équations aux dérivées partielles','Florence HUBERT; John HUBBARD',NULL,'Vuibert',NULL,NULL),
(1249,'L''enseignement des sciences mathématiques','Jean-Pierre KAHANE',NULL,'Odile Jacob',NULL,NULL),
(1251,'A Companion to Analysis. A Second First and First Second Course in Analysis','Thomas W. KÖRNER',NULL,'American Mathematical Society',NULL,NULL),
(1252,'Mesure, intégration, convolution et transformée de Fourier des fonctions','El Haj LAAMRI',NULL,'Dunod',NULL,NULL),
(1253,'Géométrie affine, projective, euclidienne et anallagmatique','Yves LADEGAILLERIE',NULL,'Ellipses',NULL,NULL),
(1257,'Algèbre. Cours et exercices','Serge LANG','3','Dunod',NULL,'3e édition'),
(1258,'Géométrie pour le CAPES et l''agrégation','Guy LAVILLE',NULL,'Ellipses',NULL,NULL),
(1259,'Statistique et probabilités','Jean-Pierre LECOUTRE',NULL,'Dunod',NULL,NULL),
(1262,'Pile ou face. Une introduction aux théorèmes limites du calcul des probabilités','Emmanuel LESIGNE',NULL,'Ellipses',NULL,NULL),
(1267,'Mathématiques L1 : cours complet avec 1000 tests et exercices corrigés','Jean-Pierre MARCO; Laurent LAZZARINI',NULL,'Pearson Éducation',NULL,NULL),
(1271,'Nombres et algèbre','Jean-Yves MÉRINDOL',NULL,'EDP Sciences',NULL,NULL),
(1272,'Method X : Algèbre. 250 méthodes, 250 exercices corrigés','Xavier MERLIN',NULL,'Ellipses',NULL,NULL),
(1274,'Mathématiques pour le calcul formel','Maurice MIGNOTTE',NULL,'PUF',NULL,NULL),
(1275,'Introduction à la théorie des groupes de Lie classiques','Rached MNEIMNÉ; Frédéric TESTARD',NULL,'Hermann',NULL,NULL),
(1276,'Éléments de géométrie, actions de groupes','Rached MNEIMNÉ',NULL,'Cassini',NULL,NULL),
(1277,'Réduction des endomorphismes','Rached MNEIMNÉ',NULL,'Calvage & Mounet',NULL,NULL),
(1278,'Géométrie. Cours et 400 exercices corrigés','Jean-Marie MONIER','2000','Dunod',2000,'2e édition'),
(1282,'Algèbre MP. Cours et 500 exercices corrigés','Jean-Marie MONIER','4','Dunod',2004,'4e édition'),
(1283,'Agrég. de maths. Épreuve orale. 68 thèmes pour se préparer efficacement','Ivan NOURDIN',NULL,'Dunod',NULL,NULL),
(1285,'Probabilités 1','Jean-Yves OUVRARD',NULL,'Cassini',NULL,NULL),
(1286,'Probabilités 2','Jean-Yves OUVRARD',NULL,'Cassini',NULL,NULL),
(1287,'Éléments d''analyse complexe','Jean-François PABION',NULL,'Ellipses',NULL,NULL),
(1288,'En passant par hasard… Les probabilités de tous les jours','Gilles PAGÈS; Claude BOUZITAT',NULL,'Vuibert',NULL,NULL),
(1291,'Cours d''analyse','Alain POMMELLET',NULL,'Ellipses',NULL,NULL),
(1292,'Problèmes et théorèmes d''algèbre linéaire','Victor V. PRASOLOV',NULL,'Cassini',NULL,NULL),
(1293,'Topologie. Cours et exercices corrigés','Hervé QUEFFÉLEC',NULL,'Dunod',NULL,NULL),
(1294,'Analyse pour l''agrégation. Cours et exercices corrigés','Hervé QUEFFÉLEC; Claude ZUILY','3','Dunod',2007,'3e édition');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1188 OR (SELECT count(*) FROM book_author)<>3803 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=376) IS DISTINCT FROM ARRAY[619,556,128,146,1052,1053,1161]::bigint[] OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1267) IS DISTINCT FROM ARRAY[619,556]::bigint[] OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1178) IS DISTINCT FROM ARRAY[202]::bigint[] THEN RAISE EXCEPTION 'Roster mismatch'; END IF;
 IF EXISTS(SELECT FROM authors WHERE last_name ILIKE 'MIARA') OR NOT EXISTS(SELECT FROM authors WHERE author_id=939 AND first_name='Jean-Marie' AND last_name='THOMAS' AND suffix IS NULL) OR NOT EXISTS(SELECT FROM book_author WHERE author_id=939 AND book_id=1303) THEN RAISE EXCEPTION 'Ciarlet coauthor authority mismatch'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) VALUES ('Bernadette','MIARA') RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE new_credit ON COMMIT DROP AS
SELECT 1267::bigint AS book_id,author_id,position FROM old_credits WHERE book_id=376 AND position>2
UNION ALL SELECT 1178,author_id,2 FROM inserted_authors
UNION ALL SELECT 1178,939,3;
DO $$ BEGIN
 IF (SELECT count(*) FROM new_credit)<>7 OR EXISTS(SELECT FROM new_credit n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Unexpected new contributor set'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credit;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3810 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credit)) OR EXISTS(SELECT * FROM new_credit EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credits changed'; END IF;
 IF (SELECT count(*) FROM authors)<>1189 OR EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected author changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t

 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
