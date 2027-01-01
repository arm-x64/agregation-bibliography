# Complétion des ISBN — checkpoint 352

## Périmètre et méthode

La revue de la file `data/review/isbn-queue-351.csv` couvre toutes les 50 références datées de priorité `4_DATE` encore `A_REVOIR`. Les 35 premières ont été examinées séparément des 15 dernières, puis les décisions réunies dans `scripts/review/isbn_decisions_352.py`. Les références et les motifs précédents restent accessibles dans le journal et la file cumulatifs. Le checkpoint 351 publié (`e47de4d6532b512d529441d70b33c7d0bdbf1daf`, source `6603e1beb448d17fbd6f0674df80cad4e4efc54d`) constitue la base : la projection JSON de travail, dérivée du 350 public vérifié et des quatre ajouts 351, a été vérifiée par SHA-256 `f84770e1cca50b832357ce0e786e220df50480a7da2b821400780cceeea486ad`. La restauration indépendante du dump 351 publié valide ensuite les identités et anciennes valeurs en base.

## Deux ajouts, 48 réserves concrètes

- **2397 — Aebischer, Analyse L1 (Vuibert, 2011)** : l'URL de l'entrée originale NewMegaMaths contient directement l'ISBN-10 `2311002740` ; les deux notices institutionnelles de Biskra et Chlef corroborent le papier. ISBN-13 `9782311002744`. La notice 2400 reste distincte sans ISBN : son entrée originale ne porte pas le lien.
- **2413 — Calot, Cours de calcul de probabilités (Dunod, 1967)** : citation originale datée, recension contemporaine de 1967 confirmant la deuxième édition, notices institutionnelles ENP, ENSTP et Chlef corroborant l'identifiant du papier `9782040016593`. Identifiant rétrospectif de catalogue : aucune affirmation qu'un ISBN figurait sur l'impression de 1967. Le volume d'exercices 2414 est distinct. Pas de modification de l'année ni d'ajout du numéro d'édition.

Les 48 autres références restent sans ISBN : équivalents déjà attribués, citations de conseil ne distinguant pas le support, éditions concurrentes ou titres agrégés. L'examen des liens des sources historiques (Animathor, nthiery, Coindesmaths, Le Barbenchon, Dadoun) ne suffit pas à lever ces réserves. Les liens ne sont pas assimilés à la preuve d'une manifestation lorsqu'ils sont étrangers à l'ouvrage. Les décisions individuelles et les citations sont dans `data/review/isbn-review-352.csv`, les valeurs exactes dans `data/review/editions-352.csv` (SHA-256 canonique `6d194be7f5f5d39d7e97670bb532c93e506bed298920b239d34e8b32180eb883`). Aucun transfert entre notices ni fusion.

## Résultat et vérification

- 2 320 notices, 3 221 liens sources, 698 ISBN renseignés et 1 622 absents ; exactement deux champs ISBN remplis, aucun autre champ modifié.
- 64 domaines, 1 328 années et 1 960 éditions non renseignés, inchangés.
- 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle.
- Sur les 1 717 lignes de la file d'origine : 95 ajouts cumulés, 675 réserves concrètes, 439 mentions historiques à relire (137 de priorité 4, 302 de priorité 5), 259 références à examiner de priorité 5, 249 identités à préciser. Les 50 références datées initialement `A_REVOIR` sont épuisées ; la prochaine cohorte est historique, et non une répétition des réserves sans preuve nouvelle. L'ensemble du catalogue n'est pas épuisé.
- PostgreSQL 17.12 restauré depuis le dump 351 avec SHA valide. Prévisualisation sans écriture ; application et deux lignes exactes ; cinq refus attendus (identité/provenance, collision ISBN-10 équivalente, annulation prématurée, répétition, modification manuelle). Comparaison des champs non ciblés et des 21 empreintes protégées, contrôle du graphe, annulation avec 23 empreintes identiques à la base, réapplication identique : succès (exit 0). Voir `logs/metadata/352_metadata_execution.md`.

Aucune publication distante, export, modification du site ni de ses données personnelles n'est exécutée par cette revue indépendante. Le script de validation exercé est l'entrée PostgreSQL réelle de migration et de restauration ; la mise en ligne de 352 n'est pas vérifiée ici.
