BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,old_title text,credit text,new_title text,new_year int,new_edition text,new_pub text,detail text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(2103,'Les bases de Bernstein','Bernard MOURRAIN; Fabrice ROUILLIER; Marie-Françoise ROY','Bernstein’s basis and real root isolation',2004,'Version du 20 octobre 2004',NULL,'Lien original erroné /documentation/ ; document retrouvé sous /documents/, titre, trois auteurs et date vérifiés. Version manuscrite, non édition imprimée.'),
(2117,'Des développements',NULL,'Listes de développements possibles en analyse pour l’agrégation',NULL,NULL,NULL,'Document PostScript original, page de titre signée Étienne Mann. Pas de date explicite de publication.'),
(2129,'À propos de l’exponentielle','Jean-Pierre DEMAILLY','Puissances, exponentielles, logarithmes de l’école primaire jusqu’à la terminale',2007,'Version du 14 février 2007',NULL,'Version datée sur la première page.'),
(2130,'Un cas particulier du théorème de Feit-Thompson','Rachid BEKHTAOUI','Cas particulier du théorème de Feit-Thompson',2006,NULL,NULL,'Mémoire de M1 (T.E.R.), Université Pierre et Marie Curie, 7 juillet 2006.'),
(2131,'Sur les fonctions convexes','Wacław SIERPIŃSKI','Sur les fonctions convexes mesurables',1920,NULL,NULL,'Fundamenta Mathematicae 1 (1920), pp. 125–128, DOI 10.4064/fm-1-1-125-128.'),
(2132,'Un rapport sur la géométrie affine','Daniel PERRIN','Une illustration du rapport sur la géométrie de la commission Kahane : l’exemple de la géométrie affine du collège',2000,NULL,NULL,'Article Bulletin de l’APMEP n° 431, pp. 758–784 (2000), confirmé par Publimath ; version en ligne non paginée comme l’imprimé.'),
(2134,'Une introduction à la géométrie projective','Patrick ETYNGIER','Introduction intuitive à la géométrie projective',2003,'Version 1.0',NULL,'Tutoriel, juin 2003 ; projet de fin d’études.'),
(2135,'Le groupe des isométries affines','Michel COSTE','Groupe des isométries affines',2007,NULL,NULL,'Première page datée du 23 septembre 2007.'),
(2136,'Sur les groupes finis et de Lie','Yvette KOSMANN-SCHWARZBACH','Groupes et Symétries : Groupes finis, Groupes et Algèbres de Lie, Représentations',2003,'Édition 2003',NULL,'Cours MAT553, promotion 2001 ; seule l’édition explicite 2003 est retenue.'),
(2137,'Le calcul d’intégrales eulériennes',NULL,'Intégrale d’Euler',NULL,NULL,NULL,'Feuille anonyme de trois pages, date non établie.'),
(2138,'Le centenaire de l’intégrale de Lebesgue','Jean-Michel BONY; Gustave CHOQUET; Gilles LEBEAU','Le centenaire de l’intégrale de Lebesgue',2001,NULL,NULL,'Comptes rendus de l’Académie des sciences, Paris, 332, série I (2001), pp. 85–90 ; scan de la première page.'),
(2139,'Une introduction à Scilab','Bruno PINÇON','Une introduction à Scilab',NULL,'Version 0.9999 α',NULL,'Version explicitement indiquée, date de création PDF non utilisée.'),
(2140,'Des inversions et des nombres complexes','Marc SAGE','Inversions, complexes et applications',2005,NULL,NULL,'Document daté du 7 octobre 2005.'),
(2141,'Le théorème de Kakeya (partie 1 et partie 2)','Qazi Ghulam MOHAMMAD','Le théorème de Kakeya (partie 1 et partie 2)',NULL,NULL,NULL,'Source regroupant deux articles de Q. G. Mohammad : Location of the Zeros of Polynomials, American Mathematical Monthly 74/3 (1967), 290–292, JSTOR 2316028 ; On the Zeros of Polynomials, 72/6 (1965), 631–633, JSTOR 2313853. Pas de date unique, pas de scission de fiche.'),
(2142,'Une introduction à LaTeX','Michael DOWNES','Short Math Guide for LaTeX',2002,'Version 1.09',NULL,'Version datée du 22 mars 2002, American Mathematical Society ; ne pas confondre avec la révision ultérieure de Barbara Beeton.'),
(2143,'Un framabook sur LaTeX','Vincent LOZANO','Tout ce que vous avez toujours voulu savoir sur LaTeX sans jamais oser le demander',NULL,NULL,NULL,'Lien d’origine 404, mais titre distinctif et auteur confirmés par les archives officielles Framabook ; édition 2008 ou 2013 non départagée.'),
(2144,'Des leçons d’analyse','Gabriel PEYRÉ','Liste des leçons d’analyse',2002,NULL,NULL,'Document daté du 5 octobre 2002.'),
(2145,'Un lexique anglais→français, français→anglais et français↔anglais pour le collège',NULL,'Un lexique anglais→français, français→anglais et français↔anglais pour le collège',NULL,NULL,NULL,'Trois fichiers distincts regroupés dans la citation. Le troisième, LEXICOL, nomme Alain Larroche ; les deux glossaires généraux portent Louise Chady dans les métadonnées PDF uniquement, sans attribution textuelle vérifiée. Roster partiel ; ne pas attribuer les trois documents à Larroche.'),
(2147,'Sur les matrices de passage','Annette PAUGAM','Matrice de passage et changement de base',2005,NULL,NULL,'Université de Rennes 1, 12 mai 2005.'),
(2148,'Nilpotent et diagonalisable','Dominique HOAREAU','Nilpotent et diagonalisable, je t’aime, moi non plus…',NULL,NULL,NULL,'Titre et auteur sur la première page, date non établie.'),
(2149,'Les nombres p-adiques','Loïc MEREL','Nombres algébriques et nombres p-adiques',NULL,'Année universitaire 2003–2004',NULL,'Cours préparatoire aux études doctorales, Universités Pierre et Marie Curie et Denis Diderot.'),
(2151,'p-adic numbers','Andrew J. BAKER','An Introduction to p-adic Numbers and p-adic Analysis',2007,NULL,NULL,'Page de titre datée du 12 août 2007.'),
(2152,'Sur π et le cercle',NULL,'Le nombre π et le cercle',NULL,NULL,NULL,'Document de 19 pages, décrit dans les métadonnées comme partie d’un rapport de recherche ; auteur non indiqué.'),
(2154,'Des produits tensoriels et Gl(E)','Adrien BROCHIER','Produits tensoriels de représentations irréductibles de GL(E) et coefficients de Littlewood-Richardson',NULL,'Année universitaire 2006–2007',NULL,'Mémoire de stage de Master 2, sous la direction de Bernard Leclerc (pas co-auteur).'),
(2155,'La réduction des endomorphismes','Olivier DEBARRE','Réduction des endomorphismes',NULL,NULL,NULL,'Titre exact des notes de cours ; pas de date explicite vérifiée.'),
(2156,'La réduction de Jordan',NULL,'Pratique de la réduction de Jordan',NULL,NULL,NULL,'Document de deux pages ; les métadonnées indiquent seulement vincent, identité et date non établies.'),
(2157,'La référence et l’existence selon Frege',NULL,'Référence et existence : une défense de Frege',2003,NULL,NULL,'Titre exact concordant avec l’article de Pascal Ludwig, Quaestio 3 (2003), p. 391 et suivantes, catalogue Brepols et sommaire officiel. Le PDF lié est une version de 22 pages sans signature ; identification par titre distinctif.'),
(2158,'Sur la règle de Newton','Daniel J. ACOSTA','Newton''s Rule of Signs for Imaginary Roots',2003,NULL,NULL,'American Mathematical Monthly 110/8 (octobre 2003), pp. 694–706.'),
(2159,'Semialgebraic geometry','Michel COSTE','An Introduction to Semialgebraic Geometry',2002,NULL,NULL,'Cours daté d’octobre 2002.'),
(2160,'Autour de l’intégrale de x puissance x','David BORWEIN; Jonathan M. BORWEIN','Some Remarkable Properties of Sinc and Related Integrals',2001,NULL,NULL,'Titre du manuscrit lié ; article publié dans The Ramanujan Journal 5/1 (2001), pp. 73–89, DOI 10.1023/A:1011497229317. Année de l’article, pas de date de création PDF.'),
(2161,'Des sous-groupes de ℝn',NULL,'Sous-groupes de ℝn',NULL,NULL,NULL,'Document anonyme de six pages, auteur et date non établis.'),
(2162,'Les nombres surréels','Donald E. KNUTH','Les Nombres Surréels, ou comment deux anciens étudiants découvrirent les mathématiques pures et vécurent heureux',1997,'Traduction française du 2 mars 1997',NULL,'Traduction de Daniel E. Loeb et Hélène Loeb, d’après original Addison Wesley © 1974. Les traducteurs sont explicitement distingués de l’auteur ; pas d’ISBN de l’original attribué à cette traduction.'),
(2163,'Les systèmes de fonctions itérées','Raouf HAMZAOUI','Représentations graphiques relatives aux systèmes de fonctions itérées du plan',1993,NULL,NULL,'Mémoire de M.Sc., Université de Montréal, août 1993. Le lien suffixé PDF fournit du PostScript, converti en mode sûr ; titre, auteur et date confirmés.'),
(2164,'De la topologie','Jérôme DRONIOU','Topologie',NULL,'Année universitaire 2005–2006',NULL,'Feuille d’exercices d’agrégation, Université de Montpellier II.'),
(2165,'Sur la topologie, les espaces normés, le calcul différentiel et les complexes','Jean SAINT RAYMOND','Topologie, Espaces Normés, Calcul Différentiel et Variable Complexe',NULL,NULL,NULL,'Polycopié de licence, Université Pierre et Marie Curie. Ne pas attribuer la date de création PDF à l’édition.'),
(2166,'Sur les triangles semblables','Daniel PERRIN','Géométrie euclidienne, invariants, cas d’isométrie et de similitude des triangles',NULL,NULL,NULL,'Conférence sous forme de notes, date explicite non vérifiée.'),
(2167,'La trisection de l’angle','Jean JACQUELIN','Trisection de l’angle à la règle et au compas',2007,NULL,NULL,'Date du 25 novembre 2007 indiquée en dernière page.'),
(2168,'Le théorème de Wedderburn','Gabriel CHÊNEVERT','Le théorème de Wedderburn',2001,NULL,NULL,'Exposé final MAT 7600, novembre 2001.'),
(2169,'14 preuves de π²/6','Robin CHAPMAN','Evaluating ζ(2)',2003,'Version corrigée du 7 juillet 2003',NULL,'Document du 30 avril 1999, explicitement corrigé le 7 juillet 2003.'),
(2170,'Deux autres calculs de π²/6','Mohamed HOUSNI','Démonstration de ζ(2) = π²/6',2006,NULL,NULL,'Date du 13 août 2006 et identité concordant avec la citation.');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1200 OR (SELECT count(*) FROM book_author)<>3846 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.old_title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE NOT EXISTS(SELECT FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id=v.id AND i.raw_data->>'title'=v.old_title)) THEN RAISE EXCEPTION 'Source title mismatch'; END IF;
 IF EXISTS(SELECT FROM book_author WHERE book_id IN (2117,2145,2157)) OR EXISTS(SELECT FROM authors WHERE last_name ~* '^(MANN|LARROCHE|LUDWIG)$') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=2145 AND additional_authors=false AND unresolved_authors IS NULL) THEN RAISE EXCEPTION 'Authority or roster precondition failed'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) VALUES ('Étienne','MANN'),('Alain','LARROCHE'),('Pascal','LUDWIG') RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE expected_credits (LIKE book_author INCLUDING DEFAULTS) ON COMMIT DROP;
INSERT INTO expected_credits SELECT * FROM old_credits;
INSERT INTO expected_credits SELECT CASE last_name WHEN 'MANN' THEN 2117 WHEN 'LARROCHE' THEN 2145 ELSE 2157 END,author_id,1 FROM inserted_authors;
INSERT INTO book_author SELECT CASE last_name WHEN 'MANN' THEN 2117 WHEN 'LARROCHE' THEN 2145 ELSE 2157 END,author_id,1 FROM inserted_authors;
UPDATE book_record SET additional_authors=true WHERE book_id=2145;
UPDATE book_record b SET title=v.new_title,publication_year=v.new_year,edition_label=v.new_edition,publisher=v.new_pub,notes=concat_ws(E'\n',b.notes,v.detail) FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) LEFT JOIN review_target v ON v.id=s.book_id WHERE
 CASE WHEN v.id IS NOT NULL THEN (to_jsonb(s)-'title'-'publication_year'-'edition_label'-'publisher'-'notes'-'additional_authors') IS DISTINCT FROM (to_jsonb(b)-'title'-'publication_year'-'edition_label'-'publisher'-'notes'-'additional_authors') OR b.additional_authors IS DISTINCT FROM (s.additional_authors OR b.book_id=2145)
 ELSE to_jsonb(s) IS DISTINCT FROM to_jsonb(b) END) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id JOIN old_books s USING(book_id) WHERE b.title IS DISTINCT FROM v.new_title OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition OR b.publisher IS DISTINCT FROM v.new_pub OR b.notes IS DISTINCT FROM concat_ws(E'\n',s.notes,v.detail)) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM authors)<>1203 OR EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected author changes'; END IF;
 IF (SELECT count(*) FROM book_author)<>3849 OR EXISTS(SELECT * FROM expected_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT * FROM book_author EXCEPT SELECT * FROM expected_credits) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn,notes FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
