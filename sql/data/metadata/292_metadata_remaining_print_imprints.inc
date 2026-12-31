CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(2934,'Agrégation de mathématiques : questions délicates en algèbre et géométrie','Annette PAUGAM','Dunod',NULL,NULL),
(2936,'Nouvelles histoires hédonistes de groupes et de géométries, 1 et 2','Philippe CALDERO; Jérôme GERMONI','Calvage & Mounet',NULL,NULL),
(2940,'Real and complex analysis','Walter RUDIN','McGraw-Hill',NULL,NULL),
(2953,'Arithmétique','Marc HINDRY','Calvage & Mounet',NULL,NULL),
(2955,'Invitation aux formes quadratiques','Clément DE SEGUINS PAZZIS','Calvage & Mounet',NULL,NULL),
(2959,'Extensions de corps','Josette CALAIS','Ellipses',NULL,NULL),
(2962,'Field Theory','Steven ROMAN','Springer',NULL,NULL),
(2963,'Introduction to finite fields and their applications','Rudolf LIDL; Harald NIEDERREITER','Cambridge University Press',1994,'2nd edition, revised'),
(2964,'Analyse complexe','Martine QUEFFÉLEC; Hervé QUEFFÉLEC','Calvage & Mounet',NULL,NULL),
(2988,'Probabilités et statistiques pour l''épreuve de modélisation','Marie-Line CHABANOL; Jean-Jacques RUCH','Ellipses',NULL,NULL),
(2989,'Les mots et les maths','Bertrand HAUCHECORNE','Ellipses',NULL,NULL),
(2990,'Des mathématiciens de A à Z','Bertrand HAUCHECORNE; Daniel SURATTEAU','Ellipses',NULL,NULL);
\ir shared/snapshot_books.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3857 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS DISTINCT FROM CASE WHEN v.id=2963 THEN '"Revised edition"' ELSE NULL END) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
\ir shared/apply_imprint.inc
