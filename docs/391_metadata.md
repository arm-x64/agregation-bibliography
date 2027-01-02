# 391 — manifestations identifiées et citations datées

Base checkpoint 390 vérifié : 795 ISBN, 1 124 années, 424 mentions d’édition, 2 320 notices, 3 221 citations, 107 dépendances (267 couples accessibles). Aucun ISBN ni autre champ existant modifié.

## Recherche

Le script `scripts/review/screen_391_editions.py` a recensé 490 champs édition A_REVOIR avec ISBN connu : 281 notices déjà interrogées ou prises en charge indépendamment, 209 autres. Le journal des résultats anciens est réexaminé sans répétition des requêtes. Le script `scripts/review/check_391_authority.py` interroge 100 nouveaux ISBN, à partir de la notice 1344 jusqu'à 2218. Les champs nationaux 205 sont contrôlés avec exactitude du titre, du support et de l’ISBN. Les recherches complémentaires écartent les mentions de volume, de simple tirage, de nouvelle présentation ou de date ambiguë. Le journal conserve les preuves des nouvelles requêtes pour éviter leur réitération.

Les décisions portent également sur les citations originales datées sous examen indépendant : Geddes 1992, De Biasi 2004, Ralston–Rabinowitz ISE, Lax, Demazure, Goblot et Kolmogorov–Fomine (Mir), ainsi que le manuel Pearson L1. Pour ce dernier, la fiche universitaire identifie précisément la première édition du 13 juin 2007, même sur une impression 2010 (la deuxième édition a son propre ISBN), et PubliMath atteste le même ISBN papier en 2007. Le Sudoc distingue les autres tirages 2010/2011. L'année enregistrée est donc bibliographique, pas la date de tirage de l'exemplaire détenu. Les sources Dog et les témoins nationaux corroborent les dates de Goblot et du Kolmogorov–Fomine en traduction française publiée à Moscou chez Mir, sans transférer d'ISBN. La référence Ralston à l'International Student Edition avec deux auteurs permet de renseigner la seconde édition sans identifier le tirage ni l'année.

Les réserves antérieures sont préservées. Les éditions distinctes 2017/2021 chez Berthelin sous ISBN identique, la divergence d'ordinal Audin entre catalogue éditeur et Sudoc, l'absence de preuve de la troisième édition sur le tirage 1993 d'Arnaudiès et l'incertitude entre cinquième édition et nouvelle présentation Ciarlet restent ouvertes. Tisseron, les présentations Dunod de Hirsch/Lacombe et l'agrégat Arnaudiès ne justifient pas un ordinal. L’édition revue et corrigée de Tauvel est attestée par le champ205 exact, avec un prédécesseur 2007 distinct, mais aucun ordinal n'est inféré. La 2e édition Sorosina est explicitement corroborée par le résumé de l'éditeur dans la notice universitaire exacte.

Les 100 requêtes nationales sont terminées, dont cinq HTTP 503 sans contournement. L’édition 1956 Nourdin est explicitement seconde dans Sudoc. L’édition 2040 Ruget est explicitement première auprès de Springer, qui identifie l'ISBN papier. Son année 2001 déjà renseignée est préservée malgré une date de mise en vente fin 2000.

## Résultat

| Champ | Avant | Ajout | Après |
|---|---:|---:|---:|
| ISBN renseignés | 795 | 0 | 795 |
| Années renseignées | 1 124 | 3 | 1 127 |
| Éditions renseignées | 424 | 10 | 434 |

12 notices changées, 13 valeurs ajoutées. CSV `data/review/editions-391.csv`, empreinte canonique `76e8abeaa1333ee90930a346910ff8128de65a1e159710022da49f026154b5f3`. File durable préservant ses 3 288 clés : 2 995 A_REVOIR, 43 HOLD_DATE, 41 HOLD_EDITION, 115 AJOUT_386, 15 AJOUT_387, 38 AJOUT_388, 10 AJOUT_389, 18 AJOUT_390, 13 AJOUT_391. Les résultats négatifs non conclusifs ne sont pas déclarés définitivement épuisés; le journal mémorise les IDs interrogés. Au moins 109 autres ISBN étaient hors du lot de 100; les recherches complémentaires restent possibles.

## Validation

Le script `scripts/bash/restore_391_metadata_test.sh` restaure l'archive publiée 390 dans un cluster isolé PostgreSQL17.12. Contrôle du CSV et des identités, aperçu puis application, six refus attendus (identité/éditeur/ISBN modifiés, annulation prématurée, application répétée, valeur modifiée), annulation et réapplication, comparaison de tous champs non modifiés, 21 empreintes protégées et 23 empreintes identiques à l’annulation, validation du graphe et des compteurs. Journal `logs/metadata/391_metadata_execution.md`. Aucune écriture distante ou publique par l'agent; intégration et vérification de l'entrée utilisateur par le parent.
