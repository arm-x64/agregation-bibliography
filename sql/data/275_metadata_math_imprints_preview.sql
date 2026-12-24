BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(342,'Exercices de mathématiques','Thierry DUGARDIN; Marc REZZOUK','Dunod'),
(361,'Algèbre et probabilités','Xavier GOURDON','Ellipses'),
(369,'Algèbre, vol. 2. Groupes','Aviva SZPIRGLAS','Cassini'),
(370,'Petit guide de calcul différentiel [Doublon]','François ROUVIÈRE','Cassini'),
(371,'Carnet de voyage en Analystan','Philippe CALDERO','Calvage & Mounet'),
(372,'Thèmes pour l''agrégation de mathématiques - Eléments de cours, développements et exercices corrigés','Mohamed HOUKARI','Ellipses'),
(374,'Cours de mathématiques spéciales. Tome 2 : topologie, analyse réelle','Bernard GOSTIAUX','PUF'),
(375,'Mathématiques Tout-en-un pour la Licence 2','Jean-Pierre RAMIS; André WARUSFEL','Dunod'),
(376,'Mathématiques L1','Jean-Pierre MARCO; Laurent LAZZARINI; Hassan BOUALEM; Robert BROUZET; Bernhard ELSNER; Laurent KACZMAREK; Denis PENNEQUIN','Pearson'),
(377,'Mathématiques spéciales - Algèbre','Jean FRANCHINI; Jean-Claude JACQUENS','Ellipses'),
(380,'Algebraic Number Theory','Richard MOLLIN','Chapman & Hall/CRC'),
(381,'Préparation à l''agregation : développements d''analyse','Karine MADÈRE','Ellipses'),
(383,'Chaînes de Markov : cours, exercices et corrigés détaillés','Carl GRAHAM','Dunod'),
(388,'Algorithmique algébrique','Patrice NAUDIN; Claude QUITTÉ','Masson'),
(392,'Introduction à l''analyse complexe','Noureddine EL JAOUHARI','Ellipses'),
(394,'Espaces vectoriels euclidiens','Jean-Denis EIDEN','Calvage & Mounet'),
(398,'Classical topics in complex function theory','Reinhold REMMERT','Springer'),
(402,'Chemins d''Analyse','David CHIRON','Calvage & Mounet'),
(405,'Calcul différentiel - une approche progressive et pratique enrichie de 215 exercices corrigés','Mohammed EL AMRANI','Ellipses'),
(409,'Analyse pour l''agrégation de mathématiques, 40 développements, 2de édition','Julien BERNIS; Laurent BERNIS','Ellipses'),
(413,'Mathématiques, Tout-en-un pour la licence 2','Jean-Pierre RAMIS; André WARUSFEL','Dunod');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1187 OR (SELECT count(*) FROM book_author)<>3788 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub, publication_year=CASE WHEN b.book_id=409 THEN 2024 ELSE b.publication_year END, edition_label=CASE WHEN b.book_id=409 THEN '2e édition' ELSE b.edition_label END FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label') OR (s.book_id<>409 AND (s.publication_year IS DISTINCT FROM b.publication_year OR s.edition_label IS DISTINCT FROM b.edition_label)) OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR (b.book_id=409 AND (b.publication_year IS DISTINCT FROM 2024 OR b.edition_label IS DISTINCT FROM '2e édition'))) THEN RAISE EXCEPTION 'Target update failed'; END IF;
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
