-- Stored order is dependent book, then prerequisite.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_332 (LIKE public.dependency INCLUDING CONSTRAINTS,
 PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_332 (book_id,prerequisite_id,kind,note) VALUES
 (1481,671,'ESSENTIAL','[332 H85] Maîtriser les sous-espaces, applications linéaires et calcul matriciel (Gabriel) pour traiter la géométrie affine, euclidienne et projective d’Audin (chap. 1–5).'),
 (738,1481,'ESSENTIAL','[332 H85] Connaître espaces, repères, applications affines et barycentres (Audin, chap. 1), prérequis explicites de la préface de Kloeckner. Le vocabulaire des actions de groupes reste à revoir si nécessaire.'),
 (833,671,'ESSENTIAL','[332 X188] Savoir utiliser produit scalaire, bases et opérateurs linéaires (Gabriel) pour le plan tangent et l’opérateur de forme chez Oprea ; le cours de Boston University (2001) sur cette édition suppose de l’algèbre linéaire.'),
 (833,1104,'ESSENTIAL','[332 T2] Calculer dérivées de courbes vectorielles et différentielles de fonctions à plusieurs variables (Rouvière) avant les courbes et surfaces d’Oprea ; le cours de Boston University suppose le calcul multivariable.'),
 (1104,1096,'RECOMMENDED','[332 T2] Revoir le calcul différentiel de Marco et al. (partie VI) avant les exercices géométriques de Rouvière ; celui-ci fournit aussi un panorama du cours.'),
 (2350,1104,'ESSENTIAL','[332 T5] Savoir linéariser une application entre espaces euclidiens et mobiliser le théorème des fonctions implicites (Rouvière) avant les variétés de Lafontaine, dont le calcul différentiel en espaces euclidiens est un prérequis explicite.'),
 (3115,2350,'RECOMMENDED','[332 T5] Revoir les variétés lisses, les espaces tangents et les champs de vecteurs chez Lafontaine avant le traitement condensé de la topologie différentielle par Milnor ; Milnor introduit aussi ses propres notions de variété.'),
 (3115,1349,'ESSENTIAL','[332 X168] Maîtriser ouverts, continuité et compacité (Tisseron) pour le passage aux variétés topologiques et aux variétés compactes chez Milnor ; sa préface suppose des bases de topologie générale.');
