# Checkpoint 345 — complétion des ISBN (fonds physique du jury)

## Périmètre et décisions

À partir du catalogue public 344 (SHA-256 de la projection
`560ccea39d76ff8f785a9c750c80d317415b13623190796e39cc2af9d0726f40`),
revue exhaustive des 77 lignes de priorité 2, statut A_REVOIR, catégorie JURY_2026
du registre ISBN 344. Deux revues disjointes (40 + 37) ont examiné les citations
originales, les réserves antérieures, les catalogues institutionnels et éditeurs.
Douze nouveaux ISBN et 65 réserves concrètes, sans modification de titre, auteurs,
éditeur, date, édition, domaine, sources, exemplaires ou dépendances.

L'inventaire 2020 de l'agrégation interne indique p.43 que la bibliothèque est
commune avec l'externe (sauf informatique théorique). Les notices historiques
exactes sont une preuve de l'identité bibliographique du fonds, pas une preuve
d'identité du tirage matériel actuel. L'édition, le volume, les contributeurs,
le support et le nombre actuel de copies ont été comparés. Plusieurs éditions
plausibles, agrégats, désaccords éditeur/support et collisions restent en réserve.
Les ISBN historiques incorrects de 482, 522 et 741 n'ont pas été réparés par
simple calcul : des témoins indépendants confirment les identifiants retenus.
707 possède également un exemplaire dans les inventaires externes 2023 et 2024.
766 demeure en réserve faute de preuve institutionnelle de l'ISBN papier.

| Notice | ISBN attribué |
|---:|---|
|482|9782876470897|
|522|9780883850220|
|532|9782705657703|
|707|9780198532644|
|708|9782916352480|
|739|9780201896831|
|741|9780201896855|
|760|9782729878429|
|853|9788847016750|
|1033|9782744072581|
|1057|9782842250102|
|1083|9782100045907|

Les sources et motifs individuels sont dans
[`editions-345.csv`](../data/review/editions-345.csv) et
[`isbn-review-345.csv`](../data/review/isbn-review-345.csv). Aucune équivalence
ISBN-10/13 déjà présente n'est réattribuée. Le registre
[`isbn-queue-345.csv`](../data/review/isbn-queue-345.csv) préserve les 1717
identifiants de départ du parcours ISBN, les décisions précédentes et la
traçabilité des 77 décisions actuelles. Il distingue 60 AJOUT cumulés,
322 HOLD_CONCRET, 588 mentions historiques restant à relire, 249 identités
à préciser, et 498 A_REVOIR, dont 189 priorité 2, 50 priorité 4, 259 priorité 5.
Ces catégories sont une file de revue, non une preuve d'exhaustivité de recherche.

## Résultats attendus et vérification

Le catalogue attendu contient 2320 ouvrages, 663 ISBN renseignés (contre 651),
1657 ISBN NULL (contre 1669), 3221 sources, 64 sujets NULL, 1328 années NULL,
1960 libellés d'édition NULL, 107 dépendances et 267 couples accessibles.
Le lot canonique est protégé par SHA-256
`f4259045baa285d30d9236114af86e49b37bf5b0392f440b7dcd5824cfefd7fb`.

Le script de génération conserve le format des précédents lots. La restauration
isolée PostgreSQL 17 utilise le dump 344 contrôlé, avec preview, apply, undo,
replay, refus explicites et comparaison des empreintes. Consulter le
[journal d'exécution](../logs/metadata/345_metadata_execution.md) pour les résultats
effectifs. L'export final, la synchronisation et la vérification publique restent
du ressort du coordinateur.
