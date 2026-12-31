CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,old_edition text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(480,'Lectures on partial differential equations','Vladimir ARNOLD',NULL,NULL,'Springer',NULL,'9783540404484'),
(850,'Computational geometry- an introduction','Franco P. PREPARATA; Michael I. SHAMOS',NULL,NULL,'Springer',1985,NULL),
(1068,'Introduction to the theory of numbers','Harold N. SHAPIRO',NULL,NULL,'Dover',2008,'9780486466699');
\ir shared/snapshot_books.inc
\ir shared/check_jury_296.inc
\ir shared/apply_year_isbn.inc
