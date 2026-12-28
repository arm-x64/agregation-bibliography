CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(228,'Introduction à l''informatique théorique: calculabilité & complexité','Arto SALOMAA','Armand Colin'),
(332,'Analyse (capes externe, agreg interne)','Ariel DUFETEL','Vuibert'),
(333,'Probabilités et statistiques pour l''épreuvre de modélisation à l''agrégation de mathématiques','Marie-Line CHABANOL; Jean-Jacques RUCH','Ellipses'),
(337,'Theory of formal languages with applications','Dan SIMOVICI; Richard L. TENNEY','World Scientific'),
(338,'Algèbre fondamentale - Arithmétique','Georges GRAS; Marie-Nicole GRAS','Ellipses'),
(339,'Partial differential equations.','Jeffrey RAUCH','Springer'),
(343,'Manuel de Mathématiques volume 4','Gérard DEBEAUMARCHÉ','Ellipses'),
(345,'Exercices corrigés de théorie analytique et probabiliste des nombres','Gérald TENENBAUM; Jie WU','Société Mathématique de France'),
(347,'Topologie et analyse fonctionelle','Claude WAGSCHAL','Hermann'),
(348,'Analyse mathématique','Denis CHOIMET; Hervé QUEFFÉLEC','Calvage & Mounet'),
(349,'Petit compagnon des nombres et de leurs applications','Pascal BOYER','Calvage & Mounet'),
(350,'Catastrophe et bifurcations','Michel DEMAZURE','Ellipses'),
(352,'Anneaux, corps, résultants','Félix ULMER','Ellipses'),
(356,'Control and Nonlinearity','Jean-Michel CORON','American Mathematical Society'),
(357,'Fourier Analysis','Elias M. STEIN; Rami SHAKARCHI','Princeton University Press'),
(358,'Intégration et applications','Daniel LI','Ellipses'),
(360,'Introduction to Lie Algebras and Representation Theory','James E. HUMPHREYS','Springer'),
(363,'Calcul différentiel et calcul intégral','Marc CHAPERON','Dunod'),
(366,'Special functions, Introduction to Classical Functions of Mathematical Physics','Nico M. TEMME','Wiley'),
(368,'Analyse numérique matricielle','Luca AMODEI; Jean-Pierre DEDIEU','Dunod');
\ir shared/snapshot_books.inc
\ir shared/check_imprint_274.inc
\ir shared/apply_publisher.inc
