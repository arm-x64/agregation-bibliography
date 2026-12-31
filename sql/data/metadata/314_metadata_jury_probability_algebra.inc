CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(778,'exercices résolus d’analyse','Jacqueline LELONG-FERRAND',NULL,'Dunod',NULL,1977,'9782040089955'),
(780,'Les rudiments du calcul stochastique','Sabin LESSARD',NULL,'Ellipses',NULL,2023,'9782340077720'),
(783,'Maths en pratiques','François LIRET',NULL,'Dunod',NULL,2006,'9782100496297'),
(789,'Problèmes d’analyse réelle','Boris M. MAKAROV; Maria G. GOLUZINA; Andreï A. LODKIN; Anatolii N. PODKORYTOV',NULL,'Cassini',2010,2010,'9782842251246'),
(790,'Les groupes finis et leurs représentations complexes','Marie-Paule MALLIAVIN',NULL,'Masson',NULL,1981,'9782225699719'),
(796,'Analyse L3','Jean-Pierre MARCO; Hakim BOUMAZA; Benjamin COLLAS; Stéphane COLLION; Marie DELLINGER; Zoé FAGET; Laurent LAZZARINI; Florent SCHAFFHAUSER',NULL,'Pearson',NULL,2009,NULL),
(797,'Fonctions d’une variable réelle','Henri MASCART; Marius STOKA','Tome 2 : Exercices et corrigés','PUF',NULL,1986,NULL),
(798,'Fonctions d’une variable réelle','Henri MASCART; Marius STOKA','Tome 3 : Exercices et corrigés','PUF',NULL,1987,NULL),
(800,'Analyse fonctionnelle, Exercices et problèmes corrigés','Bertrand MAURY',NULL,'Ellipses',NULL,2004,'9782729819255'),
(803,'Nombres et algèbre','Jean-Yves MÉRINDOL',NULL,'EDP Sciences',2006,2006,'9782868838209'),
(805,'Probabilités : dix leçons d’introduction. École Polytechnique','Michel MÉTIVIER',NULL,'Ellipses',NULL,1987,'9782729887162'),
(806,'Agrégation interne de Mathématiques Exercices d’oral corrigés et commentés','Pierre MEUNIER','Tome 2','PUF',NULL,1998,'9782130489801'),
(807,'Agrégation interne de Mathématiques Exercices d’oral corrigés et commentés','Pierre MEUNIER','Tome 3','PUF',NULL,1998,'9782130496366'),
(808,'Algèbre avec applications à l’algorithmique et à la cryptographie','Pierre MEUNIER',NULL,'Ellipses',NULL,2010,'9782729852184'),
(811,'Éléments de géométrie : action de groupes','Rached MNEIMNÉ',NULL,'Cassini',NULL,1997,'9782842250034'),
(812,'Réduction des endomorphismes','Rached MNEIMNÉ',NULL,'Calvage & Mounet',2006,2006,'9782916352015');
\ir shared/snapshot_books.inc
\ir shared/check_volumes_310.inc
\ir shared/apply_year_isbn.inc
