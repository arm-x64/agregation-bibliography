-- Stored order is dependent book, then prerequisite.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_334 (LIKE public.dependency INCLUDING CONSTRAINTS,
 PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_334 (book_id,prerequisite_id,kind,note) VALUES
 (1012,1064,'RECOMMENDED','[334 H110] Revoir groupes, anneaux, polynômes et corps avec Risler et Boyer avant les extensions de corps de Gozard ; son livre est aussi accessible en premier cycle.'),
 (1067,1012,'ESSENTIAL','[334 X76] Savoir reconnaître les extensions normales et séparables et appliquer la correspondance de Galois (Gozard) pour la décomposition des idéaux premiers dans les extensions galoisiennes chez Samuel ; les premiers chapitres sont accessibles sans cette théorie.'),
 (3157,1067,'ESSENTIAL','[334 X73] Maîtriser les entiers algébriques, anneaux de Dedekind, idéaux et classes d’idéaux (Samuel) pour les algorithmes sur les corps de nombres de Cohen (chapitres 4–6), pas pour les premiers algorithmes élémentaires.'),
 (3157,1106,'RECOMMENDED','[334 algorithmique] Revoir les algorithmes sur les entiers, les polynômes et les corps finis avec Shoup avant les chapitres 1–3 de Cohen, qui introduit lui-même les méthodes nécessaires.'),
 (1106,2412,'RECOMMENDED','[334 arithmétique] S’exercer sur l’algorithme d’Euclide, Bézout et les congruences (Bordellès, chap. 2) avant les algorithmes modulaires de Shoup, qui reprend ces notions au début de son livre.'),
 (486,2412,'RECOMMENDED','[334 arithmétique] Revoir Bézout, inverses et congruences (Bordellès) avant les applications cryptologiques de Bailly-Maître ; ce dernier présente lui-même les bases d’arithmétique.'),
 (1535,486,'RECOMMENDED','[334 cryptographie] S’exercer sur les structures algébriques finies et les congruences (Bailly-Maître) pour les parties arithmétiques de Zémor ; Zémor contient aussi ses propres rappels de théorie des nombres.'),
 (938,486,'ESSENTIAL','[334 cryptographie] Maîtriser le calcul dans Z/nZ, les inverses modulaires et les groupes finis (Bailly-Maître ou cours équivalent) pour les exercices de théorie des nombres de niveau L3 chez Vergnaud, qui fournit des rappels.'),
 (938,1106,'RECOMMENDED','[334 algorithmique] Revoir la correction et le coût des algorithmes arithmétiques (Shoup) pour les exercices calculatoires chez Vergnaud ; ce livre contient des rappels et ne requiert pas de lire Shoup en entier.');
