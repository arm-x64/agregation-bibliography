CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1289,'Introduction à la géométrie des variétés différentiables','Mau Quan PHAM','Dunod'),
(1352,'Groupes de Lie','Rached MNEIMNÉ; Frédéric TESTARD','Hermann'),
(1360,'Théorie des groupes','Alain BOUVIER; Denis RICHARD','Hermann'),
(1362,'Analyse combinatoire (deux volumes)','Louis COMTET','PUF'),
(1365,'Probabilité (cours et exercices corrigés)','Hervé CARRIEU','EDP Sciences'),
(1379,'Problèmes choisis de mathématiques supérieures','Hervé GIANELLA; Romain KRUST; Franck TAÏEB; Nicolas TOSEL','Springer'),
(1380,'Réduction des endomorphismes, tableaux de Young, cône nilpotent','Rached MNEIMNÉ','Calvage & Mounet'),
(1381,'Algèbre et géométrie linéaires','Alexeï KOSTRIKIN; Youri MANIN','Cassini'),
(1382,'Linear Algebra Done Right','Sheldon AXLER','Springer'),
(1385,'Le groupe symétrique S4 et ses métamorphoses','Rached MNEIMNÉ; Alain DEBREIL','Calvage & Mounet'),
(1390,'Groups, Graphs and Trees','John MEIER','Cambridge University Press'),
(1399,'Analyse mathématique : grands théorèmes du vingtième siècle','Denis CHOIMET; Hervé QUEFFÉLEC','Calvage & Mounet'),
(1406,'Théorie des probabilités : une introduction élémentaire','Bernard CANDELPERGHER','Calvage & Mounet'),
(1407,'Probabilités, 1ère et 2ème années','Igor KORTCHEMSKI; Roger MANSUY','Vuibert'),
(1411,'Analyse complexe pour la licence','Patrice TAUVEL','Dunod'),
(1413,'Éléments d''analyse, d''algèbre et de théorie des nombres','Pierre COLMEZ','Éditions de l''École polytechnique'),
(1419,'Introduction to Geometry','Harold Scott MacDonald COXETER','Wiley'),
(1420,'Algèbre et géométries','Pascal BOYER','Calvage & Mounet'),
(1421,'Géométrie analytique classique','Jean-Denis EIDEN','Calvage & Mounet'),
(1426,'Topologie ou la géométrie du caoutchouc : 300 exercices corrigés pour le deuxième cycle','Élisabeth BURRONI; Jacques PENON','Ellipses'),
(1428,'Topologie des surfaces','André GRAMAIN','PUF'),
(1429,'A Topological Picturebook','George K. FRANCIS','Springer'),
(1430,'Topology of Surfaces','L. Christine KINSEY','Springer');
\ir shared/snapshot_books.inc
\ir shared/check_imprint_281.inc
\ir shared/apply_publisher.inc
