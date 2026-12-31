-- The target comes first. Use the same six decisions for application and undo.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_330 (LIKE public.dependency INCLUDING CONSTRAINTS,
    PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_330 (book_id, prerequisite_id, kind, note) VALUES
 (3212,1693,'ESSENTIAL','[330 Z58] Savoir dériver un produit et une composée pour justifier le facteur intégrant chez Zill, Wright et Cullen (§ 2.3).'),
 (3212,3211,'RECOMMENDED','[330 Z59] Revoir valeurs propres et diagonalisation chez Anton et Rorres (§ 5.1–5.2) pour les systèmes homogènes de Zill (§ 8.2). Les EDO scalaires du chapitre 2 restent accessibles sans ce détour.'),
 (3213,1096,'ESSENTIAL','[330 L4] Appliquer la règle de la chaîne en plusieurs variables (Marco et al., VI) pour dériver la solution le long des caractéristiques chez Myint-U et Debnath (chap. 2).'),
 (3213,3212,'ESSENTIAL','[330 L5] Savoir résoudre les EDO linéaires à coefficients constants (Zill, § 2.3 et 4.3) pour séparer les variables chez Myint-U et Debnath (chap. 7).'),
 (3214,1096,'ESSENTIAL','[330 L6] Pour le Pinsky retenu (AMS, 2011), calculer les dérivées partielles secondes de fonctions composées (Marco et al., VI) pour vérifier la formule de d’Alembert (§ 2.4). Titre du diagramme incertain.'),
 (3214,3212,'ESSENTIAL','[330 L5] Pour le Pinsky retenu (AMS, 2011), résoudre les EDO homogènes à coefficients constants (Zill, § 4.3) issues de la séparation des variables pour la corde vibrante (§ 2.4). Titre du diagramme incertain.');
