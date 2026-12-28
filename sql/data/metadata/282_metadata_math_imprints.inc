CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1431,'Using the Borsuk-Ulam Theorem','Jiří MATOUŠEK','Springer',NULL,NULL),
(1434,'Topology','Klaus JÄNICH','Springer',NULL,NULL),
(1438,'Souvenirs sur Sofia Kovalevskaya','Michèle AUDIN','Calvage & Mounet',2008,NULL),
(1439,'Abrégé d''histoire des mathématiques','Jean DIEUDONNÉ','Hermann',NULL,NULL),
(1538,'Mathématiques L3 : Algèbre','François ARNAULT; Gilles BAILLY-MAÎTRE; Yves BENJAMIN; Philippe DU BOIS; Lionel DUCOS; Aurélien GALATEAU; Henri LOMBARDI; Cécile POIRIER; Claude QUITTÉ; Maxime REBOUT; Matthieu ROMAGNY; Julien ROQUES','Pearson Education',NULL,NULL),
(1543,'Algèbre pour la Licence 3 : Groupes, anneaux, corps','Pascal BOYER; Jean-Jacques RISLER','Dunod',NULL,NULL),
(1551,'Introduction à la logique : théorie de la démonstration','René DAVID; Karim NOUR; Christophe RAFFALLI','Dunod',NULL,NULL),
(1555,'Analytic Combinatorics','Philippe FLAJOLET; Robert SEDGEWICK','Cambridge University Press',NULL,NULL),
(1562,'Algèbre. 2ème','Xavier GOURDON','Ellipses',2009,'2e édition'),
(1563,'Analyse. 2ème','Xavier GOURDON','Ellipses',2008,'2e édition'),
(1564,'Algèbre linéaire. 4ème','Joseph GRIFONE','Cépaduès',2011,'4e édition'),
(1571,'Introduction à la théorie des groupes de Lie classiques','Rached MNEIMNÉ; Frédéric TESTARD','Hermann',NULL,NULL),
(1574,'Analyse pour l’agrégation. 4ème','Hervé QUEFFÉLEC; Claude ZUILY','Dunod',2013,'4e édition'),
(1576,'Petit guide de calcul différentiel à l’usage de la licence et de l’agrégation. 3ème','François ROUVIÈRE','Cassini',2009,'3e édition'),
(1577,'Analyse réelle et complexe. 3ème','Walter RUDIN','Dunod',NULL,'3e édition'),
(1585,'Formal Semantics of Programming Languages','Glynn WINSKEL','MIT Press',NULL,NULL),
(1733,'Contre-exemples en mathématiques','Bertrand HAUCHECORNE','Ellipses',NULL,NULL);
\ir shared/snapshot_books.inc
\ir shared/check_imprint_281.inc
\ir shared/apply_imprint.inc
