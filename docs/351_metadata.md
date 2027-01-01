# Checkpoint 351 — fin de relecture historique priorité 2

68 pointeurs historiques restant en priorité 2 ont été contrôlés
à partir du checkpoint 350 local vérifié (projection dérivée du
dernier contrôle public et des ajouts de catalogue suivants, SHA-256
`43def453551980a1f6b96bdf361e90812c33ab820fd9139860affd2dc2994ef9`).
La mise en ligne du 350 n'était pas affirmée lors de la génération.

| Notice | ISBN papier |
|---:|---|
|906|9780471117094|
|1165|9782729841294|
|2568|9780201612448|
|2655|9782100039319|

Schneier Wiley : l'inventaire 2020 de bibliothèque commune donne
explicitement l'ISBN papier 1996 (CiNii et UMI le corroborent),
malgré les autres reliures et éditions alors existantes. L'inventaire
2026 donne un seul exemplaire du même titre/éditeur. L'identifiant
atteste l'édition bibliographique, pas le tirage matériel actuel.
Buchwalter : source Lyon cote 515.4 BUC et édition Ellipses confirmée
par Guelma. Baase/Van Gelder : archive session 2007 avec les deux
auteurs, titre et éditeur exacts, page de copyright et témoin
institutionnel ISBN papier. Deschamps et al. : archive session 2007
identifie six contributeurs et les trois programmes MPSI/PCSI/PTSI ;
les témoins 1999/2000 ont le même ISBN, les éditions concurrentes
ne correspondent pas au PTSI. Aucun ISBN transféré depuis une autre
notice ; aucune année, édition, crédit, source ou exemplaire modifié.

64 réserves concrètes, dont éditions concurrentes, identifiants déjà
attribués et manifestations non identifiées. Les motifs et sources
individuels sont conservés dans
[`editions-351.csv`](../data/review/editions-351.csv) et
[`isbn-review-351.csv`](../data/review/isbn-review-351.csv).
Le [registre](../data/review/isbn-queue-351.csv) maintient les 1717
identifiants d'origine : 93 ajouts, 627 HOLD, 439 mentions historiques
à relire, 249 identités à préciser, 309 A_REVOIR. En priorité 2,
aucun A_REVOIR ni pointeur historique ne demeure, mais 32 identités
à préciser et 410 HOLD subsistent. Les priorités 4 et 5
ne sont pas épuisées ; une mention historique n'est pas un verdict.

## Validation

2320 ouvrages, 696 ISBN renseignés contre 692, 1624 NULL contre 1628.
3221 citations, 64 sujets NULL, 1328 années NULL, 1960 éditions NULL,
107 dépendances et 267 couples accessibles inchangés.
SHA-256 canonique du lot
`0c527b892fba061727c125f6d34590636085209816e99a5c808cd78fbb122a15`.
Les tests PostgreSQL 17 restaurent le dump 350 contrôlé et vérifient
la prévisualisation, application, annulation et réapplication, les refus
explicites et les empreintes protégées. Résultats effectivement exécutés
dans le [journal](../logs/metadata/351_metadata_execution.md).
Export et déploiement relèvent du coordinateur.
