BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE,new_pub text,old_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1032,'Algorithmes efficaces en calcul formel','Alin BOSTAN; Frédéric CHYZAK; Marc GIUSTI; Romain LEBRETON; Grégoire LECERF; Bruno SALVY; Éric SCHOST',NULL,'Frédéric Chyzak',NULL,2017,'9791069909472','Frédéric Chyzak',NULL),
(1036,'Algèbre','Gilles CHRISTOL; Philippe PILIBOSSIAN; Sleiman YAMMINE','1','Ellipses',NULL,1995,'9782729845087','Ellipses',NULL),
(1037,'Algèbre','Gilles CHRISTOL; Philippe PILIBOSSIAN; Sleiman YAMMINE','2','Ellipses',NULL,1996,'9782729896898','Ellipses',NULL),
(1045,'Modélisation à l’oral de l’agrégation de calcul scientifique','Laurent DUMAS',NULL,'Ellipses',NULL,NULL,'9782729859312','Ellipses',NULL),
(1048,'Groupes et géométrie pour l’agrégation','Jean-Marc GARNIER',NULL,'Ellipses',NULL,2018,'9782340028432','Ellipses',NULL),
(1050,'Exercices corrigés posés à l’oral des ENSI','Laurent HABSIEGER; Valérie MARTEL','Tome 1 Analyse','Ellipses',NULL,NULL,'9782729886424','Ellipses',NULL),
(1058,'Nombres, mesures et géométrie','Daniel PERRIN',NULL,'Ellipses',NULL,NULL,NULL,'Cassini',NULL),
(1062,'Classical topics in complex function theory','Reinhold REMMERT',NULL,'Springer',NULL,NULL,'9780387982212','Springer',NULL),
(1065,'Newton implique Kepler','Benoît RITTAUD',NULL,'Ellipses',NULL,2017,'9782340022041','Ellipses',NULL),
(1070,'Geometry, ancient and modern','John R. SILVESTER',NULL,'Oxford Univ. Press',NULL,2001,NULL,'Oxford Univ. Press',NULL),
(1071,'Topologie et analyse','Georges SKANDALIS',NULL,'Dunod',2001,2001,'9782100045310','Dunod',NULL),
(1072,'Agrégation interne : Algèbre générale, algèbre linéaire et un peu de géométrie','Georges SKANDALIS',NULL,'Calvage & Mounet',NULL,2017,'9782916352350','Calvage & Mounet',NULL),
(1073,'Système D - Algèbre générale','Éric SOROSINA; Paul MÉTIER',NULL,'Dunod',NULL,2001,'9782100049110','Dunod',NULL),
(1074,'Enumerative combinatorics','Richard P. STANLEY','Volume I','Wadsworth & Brooks',NULL,1986,'9780534065465','Wadsworth & Brooks',NULL),
(1075,'Functional Analysis','Elias M. STEIN',NULL,'Princeton',NULL,NULL,'9780691113876','Princeton',NULL),
(1076,'Complex Analysis','Elias M. STEIN',NULL,'Princeton',NULL,2003,NULL,'Princeton',NULL),
(1077,'Fourier Analysis','Elias M. STEIN',NULL,'Princeton',NULL,2003,'9780691113845','Princeton',NULL),
(1078,'Real Analysis','Elias M. STEIN',NULL,'Princeton',NULL,2005,'9780691113869','Princeton',NULL),
(1081,'Mathématiques : Algèbre L3','Aviva SZPIRGLAS; François ARNAULT; Gilles BAILLY-MAÎTRE; Yves BENJAMIN; Philippe DU BOIS; Lionel DUCOS; Aurélien GALATEAU; Henri LOMBARDI; Cécile POIRIER; Claude QUITTÉ; Maxime REBOUT; Matthieu ROMAGNY; Julien ROQUES',NULL,'Pearson',NULL,2009,NULL,'Pearson',NULL),
(1472,'L’algèbre discrète de la transformée de Fourier','Gabriel PEYRÉ',NULL,'Ellipses',2004,2004,'9782729818678','Ellipses',NULL),
(1535,'Cours de cryptographie','Gilles ZÉMOR',NULL,'Cassini',2000,2000,'9782842250201','Cassini',NULL),
(1603,'Mathématiques pour le CAPES et l’agrégation interne','Jean DE BIASI',NULL,'Ellipses',2004,2004,'9782729818555','Ellipses',NULL),
(3049,'Analyse complexe et applications','Martine QUEFFÉLEC; Hervé QUEFFÉLEC',NULL,'Calvage & Mounet',2017,2017,'9782916352596','Calvage & Mounet',NULL);
SELECT v.id AS candidate,b.book_id AS existing,b.title,b.isbn,b.publication_year FROM review_target v JOIN book b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12)) ORDER BY v.id;
ROLLBACK;
