CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,old_edition text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(540,'Théorie de l’intégration Cours et exercices, 3ème édition','Marc BRIANE; Gilles PAGÈS','Vuibert','3e édition',2004,'3e édition revue et augmentée'),
(971,'Programmation en Python pour les mathématiques','Alexandre CASAMAYOU-BOUCAU; Pascal CHAUVIN; Guillaume CONNAN','Dunod','2e édition',2016,'2e édition'),
(980,'Probabilités et statistiques','Jérôme ESCOFFIER','Ellipses','3e édition',2020,'3e édition'),
(992,'Probabilités. Tome 2','Jean-Yves OUVRARD','Cassini','2e édition',2004,'2e édition'),
(1204,'Probability: Theory and Examples','Rick DURRETT','Duxbury Press','3rd edition',2004,'3rd edition (publication originale 2004)'),
(1257,'Algèbre. Cours et exercices','Serge LANG','Dunod','3e édition',2004,'3e édition révisée (édition française originale 2004)'),
(1280,'Algèbre MPSI. Cours, méthodes et exercices corrigés','Jean-Marie MONIER','Dunod','4',2006,'4e édition'),
(1281,'Analyse MPSI. Cours, méthodes et exercices corrigés','Jean-Marie MONIER','Dunod','5',2006,'5e édition'),
(1542,'Objectif Agrégation. 2ème','Vincent BECK; Jérôme MALICK; Gabriel PEYRÉ','H&K','2e édition',2005,'2e édition'),
(1577,'Analyse réelle et complexe. 3ème','Walter RUDIN','Dunod','3e édition',1998,'3e édition (édition française originale 1998)'),
(1696,'Probabilités et statistiques pour le CAPES et l''agrégation interne','Jérôme ESCOFFIER','Ellipses','3e édition',2020,'3e édition'),
(1701,'Éléments d''analyse réelle','Jean-Étienne ROMBALDI','EDP Sciences','2e édition',2019,'2e édition'),
(1710,'Thèmes pour l''agrégation de mathématiques','Jean-Étienne ROMBALDI','EDP Sciences','2e édition',2019,'2e édition'),
(2185,'Number Theory, vol 1','Henri COHEN','Springer','Vol. 1',2007,'Vol. 1, 1st edition'),
(2186,'Number Theory, vol 2','Henri COHEN','Springer','Vol. 2',2007,'Vol. 2, 1st edition');
\ir shared/snapshot_books.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3857 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
\ir shared/apply_year_edition.inc
