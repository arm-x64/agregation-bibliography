BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,old_title text,credit text,old_pub text,old_year int,new_pub text,new_year int,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(876,'Statistique mathématique en action','Vincent RIVOIRARD; Gilles STOLTZ','Dunod',NULL,'Vuibert',NULL,NULL),
(1306,'Statistique en action. Cours et problèmes corrigés','Vincent RIVOIRARD; Gilles STOLTZ',NULL,NULL,'Vuibert',NULL,NULL),
(1366,'Statistiques en action','Vincent RIVOIRARD; Gilles STOLTZ','Vuibert?',NULL,'Vuibert',NULL,NULL),
(2346,'Processus stochastiques','Dominique FOATA; Aimé FUCHS',NULL,NULL,'Dunod',NULL,NULL),
(2347,'Intégration et probabilités','Olivier GARET; Aline KURTZMANN',NULL,NULL,'Ellipses',NULL,NULL),
(2349,'Mesures, intégration, convolution et transformée de Fourier des fonctions : rappels de cours et exercices corrigés','El Haj LAAMRI',NULL,NULL,'Dunod',NULL,NULL),
(2351,'Leçons d''analyse','Karine MADÈRE',NULL,NULL,'Ellipses',NULL,NULL),
(2352,'Développements','Karine MADÈRE',NULL,NULL,'Ellipses',NULL,NULL),
(2358,'Analyse pour l''agrégation','Alain POMMELLET',NULL,NULL,'Ellipses',NULL,NULL),
(2361,'Statistique en action','Vincent RIVOIRARD; Gilles STOLTZ',NULL,NULL,'Vuibert',NULL,NULL),
(2362,'Interpolation et approximation polynomiale','Jean-Étienne ROMBALDI',NULL,NULL,'Vuibert',NULL,NULL),
(2365,'Analyse complexe : cours et exercices','Patrice TAUVEL',NULL,NULL,'Dunod',NULL,NULL),
(2367,'Thèmes de probabilités et statistiques','Paul S. TOULOUSE',NULL,NULL,'Dunod',NULL,NULL),
(2368,'Analyse fonctionnelle élémentaire','Michel WILLEM',NULL,NULL,'Cassini',NULL,NULL),
(2373,'Probabilité pour l''enseignement','Grégoire DUPONT',NULL,NULL,'Dunod',NULL,NULL),
(2374,'Probabilité de A à Z','François DRESS',NULL,NULL,'Dunod',NULL,NULL),
(2385,'CAPES/AGREG Maths : Préparation intensive à l''entretien',NULL,NULL,NULL,NULL,2016,'Fascicule en ligne'),
(2386,'Le Frido : Les quelques premières années de mathématiques','Laurent CLAESSENS',NULL,2016,NULL,2016,'Cours libre en ligne (GFDL)'),
(2467,'Methodix : tome 3','Xavier MERLIN',NULL,1994,'Ellipses',1994,NULL),
(2823,'Cours de mathématiques : Analyse, tome 1','Jean-Marie MONIER',NULL,NULL,'Dunod',NULL,NULL),
(2824,'Cours de mathématiques : Analyse, tome 2','Jean-Marie MONIER',NULL,NULL,'Dunod',NULL,NULL),
(2825,'Cours de mathématiques : Analyse, tome 3','Jean-Marie MONIER',NULL,NULL,'Dunod',NULL,NULL),
(2826,'Cours de mathématiques : Analyse, tome 4','Jean-Marie MONIER',NULL,NULL,'Dunod',NULL,NULL),
(2827,'Cours de mathématiques : Algèbre, tome 1','Jean-Marie MONIER',NULL,NULL,'Dunod',NULL,NULL),
(2828,'Cours de mathématiques : Algèbre, tome 2','Jean-Marie MONIER',NULL,NULL,'Dunod',NULL,NULL),
(2829,'Exercices d''analyse, MPSI','Jean-Marie MONIER',NULL,NULL,'Dunod',NULL,NULL),
(2830,'Exercices d''analyse, MP','Jean-Marie MONIER',NULL,NULL,'Dunod',NULL,NULL),
(2831,'Exercices d''algèbre et géométrie, MP','Jean-Marie MONIER',NULL,NULL,'Dunod',NULL,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3856 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.old_title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS
SELECT 2385::bigint AS book_id,author_id,1 AS position FROM authors WHERE first_name='Dany-Jack' AND last_name='MERCIER' AND suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>1 OR (SELECT count(DISTINCT position) FROM new_credits)<>1 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Credit identity/position mismatch'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3857 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;

