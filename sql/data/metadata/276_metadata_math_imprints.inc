CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(404,'Algèbre linéaire : Échappée décisive dans un territoire splendide','Patrice TAUVEL','Calvage & Mounet',2023,NULL),
(406,'Calcul scientifique : équations différentielles et équations aux dérivées partielles volume 2','Florence HUBERT; John HUBBARD','Vuibert',NULL,NULL),
(408,'Probabilités : les 62 exercices incontournables pour intégrer - MP/MP*','Adrien SCHNEIDER','Ellipses',2023,NULL),
(410,'Tout-en-un MPSI','Claude DESCHAMPS','Dunod',NULL,NULL),
(411,'Tout-en-un MP/MP*','Claude DESCHAMPS','Dunod',NULL,NULL),
(412,'Mathématiques pour l''agrégation, Analyse et probabilités','Jean-Étienne ROMBALDI','De Boeck Supérieur',2023,'1re édition'),
(415,'Maths MPSI : Tout-en-un','Roger MANSUY','Vuibert',NULL,NULL),
(416,'The Theory of Functions','Edward Charles TITCHMARSH','Clarendon Press',NULL,NULL),
(422,'Intégration: intégrale de Lebesgue et introduction à l''analyse fonctionnelle','Thierry GOUDON','Ellipses',NULL,NULL),
(423,'Géométrie, licence 3','Bruno AEBISCHER','Vuibert',NULL,NULL),
(426,'Oraux X-ENS 1 (Nouvelle édition)','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini',NULL,'Nouvelle édition'),
(427,'Oraux X-ENS 2 (Nouvelle édition)','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini',NULL,'Nouvelle édition'),
(429,'Mathématiques pour l''agrégation externe Probabilités','Walter APPEL','De Boeck Supérieur',2024,'1re édition'),
(433,'ORAUX X-ENS 7 (nouvelle édition)','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini',NULL,'Nouvelle édition'),
(436,'Calcul scientifique, équations algébriques, traitement du signal et géométrie effective','Florence HUBERT; John HUBBARD','Vuibert',NULL,NULL),
(437,'Mathématiques pour l''agrégation externe. Analyse.','Jean-Étienne ROMBALDI','De Boeck Supérieur',2024,'1re édition'),
(438,'Mathematical Tapas, Volume 2','Jean-Baptiste HIRIART-URRUTY','Springer',2017,NULL),
(441,'A Short Course on Spectral Theory','William ARVESON','Springer',NULL,NULL),
(442,'Harmonic Function Theory','Sheldon AXLER; Paul BOURDON; Wade RAMEY','Springer',NULL,NULL),
(443,'De l''Analyse fonctionnelle à la Théorie spectrale','Athanasios BATAKIS; Michel ZINSMEISTER','Calvage & Mounet',2024,NULL),
(444,'Équations différentielles ordianaires avec applications','Basem S. ATTILI; Rima CHEAYTOU','Ellipses',NULL,NULL);
\ir shared/snapshot_books.inc
\ir shared/check_imprint_274.inc
\ir shared/apply_imprint.inc
