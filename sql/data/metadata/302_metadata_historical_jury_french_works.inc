CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,old_edition text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(97,'Arithmetics','Marc HINDRY',NULL,NULL,'Springer',2011,NULL),
(99,'Coniques projectives, affines et métriques','Bruno INGRAO',NULL,NULL,'Calvage & Mounet',2011,NULL),
(348,'Analyse mathématique','Denis CHOIMET; Hervé QUEFFÉLEC',NULL,NULL,'Calvage & Mounet',2009,NULL),
(498,'Stabilité des filtres et des systèmes linéaires','Messaoud BENIDIR; Michel BARRET',NULL,NULL,'Dunod',1999,NULL),
(566,'Algèbre corporelle','Antoine CHAMBERT-LOIR',NULL,NULL,'Éditions de l’X',2005,NULL),
(631,'Les Nombres','Heinz-Dieter EBBINGHAUS; Hans HERMES; Friedrich HIRZEBRUCH; Max KOECHER; Klaus LAMOTKE; Klaus MAINZER; Jürgen NEUKIRCH; Alexander PRESTEL; Reinhold REMMERT',NULL,NULL,'Vuibert',1998,NULL),
(721,'Arithmétique','Marc HINDRY',NULL,NULL,'Calvage & Mounet',2008,NULL),
(727,'Coniques projectives, affines et métriques','Bruno INGRAO',NULL,NULL,'Calvage & Mounet',2011,NULL),
(789,'Problèmes d’analyse réelle','Boris M. MAKAROV; Maria G. GOLUZINA; Andreï A. LODKIN; Anatolii N. PODKORYTOV',NULL,NULL,'Cassini',2010,NULL),
(803,'Nombres et algèbre','Jean-Yves MÉRINDOL',NULL,NULL,'EDP Sciences',2006,NULL),
(898,'Éléments de théorie des automates','Jacques SAKAROVITCH',NULL,NULL,'Vuibert',2003,NULL),
(1271,'Nombres et algèbre','Jean-Yves MÉRINDOL',NULL,NULL,'EDP Sciences',2006,NULL),
(1396,'Problèmes d''analyse réelle','Boris M. MAKAROV; Maria G. GOLUZINA; Andreï A. LODKIN; Anatolii N. PODKORYTOV',NULL,NULL,NULL,2010,NULL),
(1399,'Analyse mathématique : grands théorèmes du vingtième siècle','Denis CHOIMET; Hervé QUEFFÉLEC',NULL,NULL,'Calvage & Mounet',2009,NULL),
(1839,'Eléments de théorie des automates','Jacques SAKAROVITCH',NULL,NULL,'Vuibert',2003,NULL),
(2573,'Stabilité des filtres et des systèmes linéaires','Michel BARRET; Messaoud BENIDIR',NULL,NULL,'Dunod',1999,NULL),
(2669,'Les nombres','Heinz-Dieter EBBINGHAUS; Hans HERMES; Friedrich HIRZEBRUCH; Max KOECHER; Klaus LAMOTKE; Klaus MAINZER; Jürgen NEUKIRCH; Alexander PRESTEL; Reinhold REMMERT',NULL,NULL,'Vuibert',1998,NULL),
(2953,'Arithmétique','Marc HINDRY',NULL,NULL,'Calvage & Mounet',2008,NULL);
\ir shared/snapshot_books.inc
\ir shared/check_jury_296.inc
UPDATE book_record b SET publication_year=v.new_year,isbn=v.isbn,publisher=CASE WHEN v.id=1396 THEN 'Cassini' ELSE v.old_pub END FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'isbn'-'publisher') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'isbn'-'publisher') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM (CASE WHEN v.id=1396 THEN 'Cassini' ELSE v.old_pub END)) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
