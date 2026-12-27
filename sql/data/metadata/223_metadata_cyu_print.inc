CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text NOT NULL UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1649,'Théorie des groupes : rappels de cours exercices et problèmes corrigés','Jean DELCOURT',NULL,'Dunod',NULL,2007,NULL,'2e édition','9782100506675'),
(1662,'Algèbre MPSI : cours méthodes et exercices corrigés','Jean-Marie MONIER','Dunod','Dunod',NULL,2006,'4e édition','4e édition','9782100498352'),
(1663,'Leçons d''algèbre : préparation à l''oral de l''agrégation','Karine MADÈRE','Ellipses','Ellipses',NULL,1998,NULL,NULL,'9782729868277'),
(1669,'400 exercices corrigés d''algèbre pour Sup : avec rappels de cours','Mohammed AASSILA',NULL,'Ellipses',NULL,2013,NULL,NULL,'9782729881733'),
(1675,'Analyse : MPSI-PCSI 1re année : cours exercices corrigés','Gilles COSTANTINI',NULL,'De Boeck Supérieur',NULL,2016,NULL,'2e édition','9782807306394'),
(1676,'Analyse : MP-MP* : 2e année : cours exercices corrigés : conforme au nouveau programme 2014','Olivier RODOT',NULL,'De Boeck Supérieur',NULL,2014,NULL,NULL,'9782804188108'),
(1685,'51 leçons pour la première épreuve orale d''exposé : agrégation interne/CAERPA mathématiques','Jamal KARMATI; Sévan POLTEAU','Dunod','Dunod',2020,2020,NULL,NULL,'9782100804559'),
(1691,'Développements d''analyse : préparation à l''oral de l''agrégation','Karine MADÈRE','Ellipses','Ellipses',NULL,1997,NULL,NULL,'9782729857080');
\ir shared/snapshot_books.inc
\ir shared/check_dated_223.inc
\ir shared/apply_edition_isbn.inc
