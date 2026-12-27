CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(552,'Théorie des probabilités','Bernard CANDELPERGHER',NULL,'Calvage & Mounet',NULL,2013,'9782916352138'),
(570,'Analyse fonctionnelle et théorie des opérateurs','Josette CHARLES; Mostafa MBEKHTA; Hervé QUEFFÉLEC',NULL,'Dunod',NULL,2010,'9782100545148'),
(590,'Théorie des groupes','Anne CORTELLA',NULL,'Vuibert',NULL,2011,'9782311002775'),
(600,'Face au jury du CAPES : Préparer les leçons d’Analyse, l’oral du CAPES de mathématiques','Stephan DE BIÈVRE',NULL,'Ellipses',NULL,2007,'9782729832186'),
(612,'Lois de conservation eulériennes, lagrangiennes et méthodes numériques','Bruno DESPRÉS',NULL,'Springer',NULL,2010,'9783642116568'),
(622,'Analyse complexe','Jacques DOUCHET',NULL,'Presses poly techniques et univ. romandes',NULL,2017,'9782889151745'),
(624,'Analyse : recueil d’exercices et aide-mémoire, volume 2','Jacques DOUCHET',NULL,'Presses poly techniques et univ. romandes',NULL,2004,'9782880745707'),
(631,'Les Nombres','Heinz-Dieter EBBINGHAUS; Hans HERMES; Friedrich HIRZEBRUCH; Max KOECHER; Klaus LAMOTKE; Klaus MAINZER; Jürgen NEUKIRCH; Alexander PRESTEL; Reinhold REMMERT',NULL,'Vuibert',1998,1998,'9782711789016'),
(632,'Géométrie analytique classique','Jean-Denis EIDEN',NULL,'Calvage & Mounet',2009,2009,'9782916352084'),
(633,'Le jardin d’Eiden','Jean-Denis EIDEN',NULL,'Calvage & Mounet',NULL,2012,'9782916352275'),
(635,'Solutions d’expert','Arthur ENGEL','Vol 1','Cassini',NULL,2007,'9782842250515'),
(636,'Solutions d’expert','Arthur ENGEL','Vol 2','Cassini',NULL,2010,'9782842250553');
\ir shared/snapshot_books.inc
\ir shared/check_volumes_310.inc
\ir shared/apply_year_isbn.inc
