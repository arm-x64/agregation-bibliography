CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text NOT NULL UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(833,'Differential Geometry and Its Applications','John OPREA','Prentice hall','Prentice hall',1997,1997,'1re édition','1re édition','9780133407389'),
(937,'Cours d’Analyse Mathématique de l’Agrégation','Jacques VAUTHIER; Jean-Jacques PRAT','Masson','Masson',1994,1994,'2e édition','2e édition','9782225844508'),
(1030,'Mathematical Statistics: Basic Ideas and Selected Topics','Peter J. BICKEL; Kjell A. DOKSUM','Prentice Hall','Prentice Hall',1977,1977,'1re édition','1re édition','9780135641477'),
(1049,'Modern computer algebra','Joachim VON ZUR GATHEN; Jürgen GERHARD','Cambridge University Press','Cambridge University Press',2003,2003,'2nd edition','2nd edition','9780521826464'),
(1086,'Generatingfunctionology','Herbert S. WILF','Academic Press','Academic Press',1994,1994,'2e édition','2e édition','9780127519562'),
(1464,'Éléments d’analyse et d’algèbre','Pierre COLMEZ','Les éditions de l’École Polytechnique','Les éditions de l’École Polytechnique',2011,2011,'2e édition','2e édition','9782730215879'),
(1487,'Théorie de l’intégration','Marc BRIANE; Gilles PAGÈS','Vuibert','Vuibert',2015,2015,'6e édition','6e édition','9782311402261'),
(1513,'Algèbre','Serge LANG','Dunod','Dunod',2014,2014,'3e édition','3e édition','9782100720040'),
(1615,'Algèbre linéaire','Joseph GRIFONE','Cépaduès','Cépaduès',2011,2011,'4e édition','4e édition','9782854289626'),
(2220,'Probability and Measure','Patrick BILLINGSLEY','Wiley','Wiley',1995,1995,'3rd edition','3rd edition','9780471007104'),
(3037,'Cours de mathématiques, tome 2 : Analyse','Jacqueline LELONG-FERRAND; Jean-Marie ARNAUDIÈS','Dunod','Dunod',1977,1977,'4e édition','4e édition','9782040071356');
\ir shared/snapshot_books.inc
\ir shared/check_print_227.inc
\ir shared/apply_edition_isbn.inc
