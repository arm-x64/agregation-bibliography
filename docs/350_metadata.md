# Checkpoint 350 — relecture des références historiques du jury

## Périmètre et décisions

55 pointeurs historiques de priorité 2 ont été contrôlés, par ordre
d'identifiant, à partir du checkpoint 349 local vérifié (projection
dérivée du dernier contrôle public et des ajouts 348–349, SHA-256
`e6c461767e77ad6000659aff15b8fe587b9ccf231c52414f3a81396844a44e36`).
La mise en ligne du 349 n'était pas affirmée lors de la génération.

| Notice | ISBN papier |
|---:|---|
|594|9780471434191|
|702|9780201558029|
|742|9780387942933|
|802|9780849385230|
|810|9782701126500|
|870|9780471708230|

Les rapports 2019/2020 et 2026 ont été contrôlés pour la provenance
physique. Le rapport 2020 documente une bibliothèque commune interne/externe.
Cox, Graham/Knuth/Patashnik, Koblitz, Menezes et al. et Rao ont un
identifiant historique explicite concordant avec l'éditeur et un
témoin indépendant de la version papier ; les lignes 2026 indiquent
un exemplaire et le même titre et éditeur. L'identifiant documente
l'édition bibliographique attestée, pas le tirage matériel d'un
exemplaire particulier. Les éditions distinctes plus récentes
et les autres notices restent inchangées. Rao : la chaîne ISBN
historique mal transcrite est corrigée uniquement sur la base de
preuves indépendantes. La date 1996/1997 de Menezes et al. reste
inchangée. Milhaud : lecture directe de la page 177 du PDF 2026
résout l'ambiguïté d'un autre nom dans la ligne OCR ; la recension
SFdS contemporaine et le livre papier attestent l'ISBN de la
monographie Belin. Pas de modification des crédits ni de l'année.

49 réserves concrètes, dont identifiants déjà attribués, citations
agrégées et éditions ou supports insuffisamment discriminés. Les
motifs individuels et liens sont consignés dans
[`editions-350.csv`](../data/review/editions-350.csv) et
[`isbn-review-350.csv`](../data/review/isbn-review-350.csv).
Le [registre](../data/review/isbn-queue-350.csv) maintient les 1717
identifiants d'origine : 89 ajouts, 563 HOLD, 507 mentions historiques
à relire, 249 identités à préciser, 309 A_REVOIR (50 priorité4,
259 priorité5). Il reste 68 pointeurs historiques et 32 identités
à préciser en priorité2. Une mention historique n'est pas un verdict.

## Validation

2320 ouvrages, 692 ISBN renseignés contre 686, 1628 NULL contre 1634.
3221 citations, 64 sujets NULL, 1328 années NULL, 1960 éditions NULL,
107 dépendances et 267 couples accessibles inchangés.
SHA-256 canonique du lot
`bcf0fc0643d4f1623afba7d3b38f44f643e56c9fab78f58ba43768adb5469322`.
Les tests PostgreSQL 17 restaurent le dump 349 contrôlé et vérifient
la prévisualisation, application, annulation et réapplication, les refus
explicites et les empreintes protégées. Résultats effectivement exécutés
dans le [journal](../logs/metadata/350_metadata_execution.md).
Export et déploiement relèvent du coordinateur.
