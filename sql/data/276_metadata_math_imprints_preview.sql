BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(404,'Algèbre linéaire : Échappée décisive dans un territoire splendide','Patrice TAUVEL','Calvage & Mounet',2023,NULL),
(406,'Calcul scientifique : équations différentielles et équations aux dérivées partielles volume 2','Florence HUBERT; John HUBBARD','Vuibert',NULL,NULL),
(408,'Probabilités : les 62 exercices incontournables pour intégrer - MP/MP*','Adrien SCHNEIDER','Ellipses',2023,NULL),
(410,'Tout-en-un MPSI','Claude DESCHAMPS','Dunod',NULL,NULL),
(411,'Tout-en-un MP/MP*','Claude DESCHAMPS','Dunod',NULL,NULL),
(412,'Mathématiques pour l''agrégation, Analyse et probabilités','Jean-Étienne ROMBALDI','De Boeck Supérieur',2023,'1re édition'),
(415,'Maths MPSI : Tout-en-un','Roger MANSUY','Vuibert',NULL,NULL),
(416,'The Theory of Functions','Edward Charles TITCHMARSH','Clarendon Press',NULL,NULL),
(422,'Intégration: intégrale de Lebesgue et introduction à l''analyse fonctionnelle','Thierry GOUDON','Ellipses',NULL,NULL),
(423,'Géométrie, licence 3','Bruno AEBISCHER','Vuibert',NULL,NULL),
(426,'Oraux X-ENS 1 (Nouvelle édition)','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini',NULL,'Nouvelle édition'),
(427,'Oraux X-ENS 2 (Nouvelle édition)','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini',NULL,'Nouvelle édition'),
(429,'Mathématiques pour l''agrégation externe Probabilités','Walter APPEL','De Boeck Supérieur',2024,'1re édition'),
(433,'ORAUX X-ENS 7 (nouvelle édition)','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini',NULL,'Nouvelle édition'),
(436,'Calcul scientifique, équations algébriques, traitement du signal et géométrie effective','Florence HUBERT; John HUBBARD','Vuibert',NULL,NULL),
(437,'Mathématiques pour l''agrégation externe. Analyse.','Jean-Étienne ROMBALDI','De Boeck Supérieur',2024,'1re édition'),
(438,'Mathematical Tapas, Volume 2','Jean-Baptiste HIRIART-URRUTY','Springer',2017,NULL),
(441,'A Short Course on Spectral Theory','William ARVESON','Springer',NULL,NULL),
(442,'Harmonic Function Theory','Sheldon AXLER; Paul BOURDON; Wade RAMEY','Springer',NULL,NULL),
(443,'De l''Analyse fonctionnelle à la Théorie spectrale','Athanasios BATAKIS; Michel ZINSMEISTER','Calvage & Mounet',2024,NULL),
(444,'Équations différentielles ordianaires avec applications','Basem S. ATTILI; Rima CHEAYTOU','Ellipses',NULL,NULL);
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
