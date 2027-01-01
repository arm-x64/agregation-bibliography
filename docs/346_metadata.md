# Checkpoint 346 — complétion des ISBN (fonds ancien du jury)

## Périmètre et décisions

À partir du catalogue public 345 (SHA-256 de la projection
`59dbdc23873674f8e9f97cb3328161fa4470d52f10e87cc514c589d9972bd568`),
54 notices de priorité 2 et statut A_REVOIR ont été revues : 37 du catalogue
Rennes A, 13 de Rennes D (2642–2670), quatre dernières citations Malle Lyon.
L'archive Rennes affichée en 2010 est explicitement le catalogue de
bibliothèque de l'agrégation du rapport du jury, session 2007. L'édition
retenue doit donc être compatible avec 2007, pas simplement avec la date
de capture de l'archive. Le rapport du jury de 2020 peut corroborer une
identité mais ne prouve pas l'édition de l'exemplaire ancien.

Six nouveaux ISBN, 48 réserves. Les ISBN déjà attribués, éditions
concurrentes, pré-ISBN, fascicules et manifestations insuffisamment
confirmées restent intacts. En particulier, les cinq Berger et cinq
Andler/Bloch/Maillard ont des identifiants déjà attribués ailleurs.
Aucune fusion ni modification de données hors ISBN.

| Notice | ISBN attribué | Témoin |
|---:|---|---|
|2566|9782130474982|NII/Institut français, PUF 1996|
|2588|9783540673033|ENP et recension 2000, Springer broché|
|2631|9782100054534|Dunod 2003 T.2, deux catalogues universitaires ; Masson antérieur et Dunod 2020 distincts|
|2642|9782100056439|Dunod 2001, deux catalogues universitaires|
|2648|9782100044467|Dunod 2000, éditeur et université|
|2666|9782711752669|2000/2001 même ISBN papier, Publimath et bibliothèques|

La preuve et le motif individuels figurent dans
[`editions-346.csv`](../data/review/editions-346.csv) et
[`isbn-review-346.csv`](../data/review/isbn-review-346.csv).
Le registre [`isbn-queue-346.csv`](../data/review/isbn-queue-346.csv)
préserve les 1717 identifiants du départ de la campagne ISBN : 66 ajouts,
370 réserves concrètes, 588 mentions historiques restant à relire,
249 identités à préciser, 444 A_REVOIR (135 priorité 2, 50 priorité 4,
259 priorité 5). Ces catégories organisent la revue, pas une preuve
d'exhaustivité des sources.

## Résultats attendus et vérification

2320 ouvrages, 669 ISBN renseignés contre 663, 1651 ISBN NULL contre 1657.
3221 citations, 64 sujets NULL, 1328 années NULL, 1960 éditions NULL,
107 dépendances et 267 couples accessibles inchangés.
Le CSV canonique est protégé par SHA-256
`b08cac83135e04b0d96c92f36e10ceefbdbe4141bd8f73ff241d66407a8d42a8`.
Les tests utilisent PostgreSQL 17 sur le dump 345 dont le SHA est contrôlé,
avec prévisualisation, application, annulation et réapplication, refus
explicites et comparaison des empreintes. Consulter le
[journal d'exécution](../logs/metadata/346_metadata_execution.md) pour les
résultats effectifs. L'export final et le déploiement restent du ressort
du coordinateur.
