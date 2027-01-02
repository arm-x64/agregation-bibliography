# Checkpoint 396 — dates de publication exactes

Le checkpoint 395 contient 2 320 notices, 3 221 citations, 107 dépendances, 795 ISBN, 1 186 années et 444 mentions d'édition. Ce lot poursuit la présélection 395 de 302 titres distinctifs sans ISBN ni date. Aucun ISBN n'est recopié entre notices; aucune fusion, correction de titre, provenance, volume, auteur, éditeur ou stock.

## Revue ciblée (citations originales et autorités)

Les sources originales ont été consultées pour les titres retenus. Les preuves individuelles figurent dans `data/review/date-edition-decisions-396.csv`, les 19 pistes effectivement réexaminées sans modification dans `data/review/date-edition-review-396.tsv` (et la revue indépendante des volumes historiques). Ce n'est pas une revue exhaustive de toute la présélection de 302 titres. Les réserves préexistantes et les citations originales sont conservées.

- 1161 Braemer/Kerbrat, Hermann 1976 : ENSMA, USTO et Mostaganem, titre exact de l'archive physique lyonnaise.
- 1274 Mignotte, *Mathématiques pour le calcul formel*, PUF 1989 : CiNii, titre et auteur, édition française distincte de la traduction 1991.
- 1276 et 1797 Mneimné, *Éléments de géométrie, actions de groupes*, Cassini 1997 : propre page de l'auteur, éditeur et ENSEA; citations originales Lyon et Naereen.
- 1325 et 2367 Toulouse, *Thèmes de probabilités et statistique*, Dunod 1999 : Batna et Guelma, titre exact; citations Lyon et Laura.
- 1362 Comtet, PUF 1970 : la référence agrège explicitement deux volumes, tous deux datés 1970, distincts de la traduction enrichie. Aucune répartition ni attribution d'ISBN.
- 1538 Pearson L3 Algèbre (2009), titre précis du volume et premier auteur Arnault, autres volumes distincts.
- 1913/1914 Moisan/Vernotte/Tosel, Ellipses 1991/1992, sous-titres spécifiques Topologie et séries / Suites et séries de fonctions, origine Thomine et catalogue universitaire.
- 2030 Allaire/Kaber, Algèbre linéaire numérique, Ellipses 2002; nom d'auteur normalisé inchangé, titre exact dans Dupuy et identité complète dans les autorités.
- 2277 Ladegaillerie, Ellipses 2003 : titre distinctif des quatre géométries, éditeur et institutions CST/Mostaganem.

### Revue indépendante des volumes physiques de Rennes

2539 Andler/Bloch/Mailliard, tome 2 Suites et séries numériques (1986), confirmé par dépôt légal, éditeur et USTO. 2581/2582 Berger, volumes 3 et 4 (1978), titres Cédic/Nathan précis; Bordeaux et Batna concordants (volume 3 aussi à Sétif). 2714–2718 Gostiaux, cinq volumes PUF (1993 pour 1–3, 1995 pour 4–5), titres individuels et année corroborés par bibliothèques, critique SMF contemporaine et métadonnées éditoriales. 2832/2833 Mutafian, volumes 1 et 2 Vuibert (1975/1976), titres et volumes attestés par Chlef, Batna et Mostaganem. La date de publication bibliographique n'est pas une date de tirage ni une preuve de l'exemplaire détenu.

Réserves maintenues, notamment Flory (éditions et dates des tomes variables); Madère (1997 vs 1998), Meunier (impr. 2009 vs commercialisation 2010), Andler (tirages distincts possibles), Berger volume 5 (1977 vs 1979), Chambert-Loir/Fermigier (1996 vs seconde édition 1997), Rio (1999 vs 2000), Perrin-Riou (2000 vs 2001), Truffault (titre et édition incertains). Voir les preuves individuelles de ces recherches dans le registre TSV, sans déduire une valeur du seul nombre à quatre chiffres.

## Contrôles

22 notices et 22 années ajoutées, zéro édition et zéro ISBN modifié. Total attendu : 1 208 années (+216 depuis 384), 444 éditions, 795 ISBN. Sur 3 288 clés champ/notice : 2 885 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 300 champs renseignés cumulativement.

Construction par `scripts/review/build_metadata_396.py ../catalogue395-root.json` et `scripts/review/build_396_sql_tests.py`. Canonique SHA-256 05cafa895e0660f0e87b2c772b79135f77d6a6b6f004f458b67113a8313b9715; file SHA-256 319267f63b9eac600b24eccbd4b5c0084d4eb4bc7768f5b23b8f2a657f63ef61. SQL réversible, égalité d'identité exacte incluant NULL, aucun SET ISBN. Voir le [journal](../logs/metadata/396_metadata_execution.md) pour les résultats PostgreSQL 17.12 réellement constatés : refus attendus, prévisualisation, application, annulation et réapplication, 21+23 empreintes et ensemble exact des 64 domaines NULL. Aucun push ou déploiement par cette préparation.
