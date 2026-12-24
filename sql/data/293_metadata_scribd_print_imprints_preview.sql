BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(3109,'Géométrie : vol. 1–5','Marcel BERGER','CEDIC-Nathan',NULL,NULL),
(3133,'Functional Analysis','Walter RUDIN','McGraw-Hill',NULL,NULL),
(3140,'Topics in the Theory of Complex Functions','Reinhold REMMERT','Springer',NULL,NULL),
(3144,'Differential Equations: A Dynamical Systems Approach','John HUBBARD; Beverly WEST','Springer',NULL,NULL),
(3145,'A First Course in Discrete Dynamical Systems','Richard A. HOLMGREN','Springer',NULL,NULL),
(3147,'Proofs from THE BOOK','Martin AIGNER; Günter M. ZIEGLER','Springer',2001,'2nd ed.'),
(3148,'Raisonnements divins','Martin AIGNER; Günter M. ZIEGLER','Springer',NULL,'Traduction française'),
(3152,'Algèbre, arithmétique et Maple','Bernadette PERRIN-RIOU','Cassini',NULL,NULL),
(3154,'The Art of Computer Programming : Fundamental Algorithms','Donald E. KNUTH','Addison-Wesley',1997,'Volume 1, 3rd ed.'),
(3155,'The Art of Computer Programming : Seminumerical Algorithms','Donald E. KNUTH','Addison-Wesley',1997,'Volume 2, 3rd ed.'),
(3156,'The Art of Computer Programming : Generating All Tuples and Permutations','Donald E. KNUTH','Addison-Wesley',2005,'Volume 4, fascicule 2'),
(3171,'Méthodes mathématiques pour les sciences physiques','Laurent SCHWARTZ','Hermann',NULL,NULL),
(3172,'Mathematical Biology','James MURRAY','Springer',NULL,NULL),
(3173,'Differential Equations and Their Applications','Martin BRAUN','Springer',NULL,NULL),
(3176,'Convergence of Probability Measures','Patrick BILLINGSLEY','Wiley',NULL,NULL),
(3178,'Probability: An Introduction','Geoffrey GRIMMETT; Dominic WELSH','Oxford University Press',NULL,NULL),
(3181,'Probabilité : tome 2','Jean-Yves OUVRARD','Cassini',NULL,NULL),
(3182,'Théories et méthodes de la statistique','Gilbert SAPORTA','Technip',NULL,NULL),
(3187,'Brownian Motion and Martingales in Analysis','Rick DURRETT','Wadsworth',NULL,NULL),
(3189,'An Introduction to Probability Theory and Its Applications : tome 1','William FELLER','Wiley',NULL,NULL),
(3190,'An Introduction to Probability Theory and Its Applications : tome 2','William FELLER','Wiley',NULL,NULL),
(3192,'Simulation and the Monte Carlo Method','Reuven Y. RUBINSTEIN','Wiley',NULL,NULL),
(3193,'Asymptotic Statistics','Aad VAN DER VAART','Cambridge University Press',NULL,NULL),
(3195,'Elements of Information Theory','Thomas M. COVER; Joy A. THOMAS','Wiley',NULL,NULL),
(3196,'Introduction au calcul stochastique appliqué à la finance','Damien LAMBERTON; Bernard LAPEYRE','Ellipses',NULL,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3857 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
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
