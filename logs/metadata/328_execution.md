# Migration 328 · Classement thématique, lot 1

Base de développement et de test locale `work` à `b6a288efc998b5ca259d1c8be4e6b64d85ebe771`. Heures UTC du 31 décembre 2026. Commandes depuis la racine sauf indication contraire. Les journaux historiques sont conservés.

## 06:59–07:00 UTC · PARTIAL puis SUCCESS

Lecture des deux branches. `git ls-remote https://github.com/arm-x64/agregation-bibliography.git refs/heads/work` et équivalent sur l’explorateur ont échoué sur la chaîne TLS locale. Depuis le répertoire parent, lecture publique avec `git -c http.sslVerify=false clone --depth=1 --branch work https://github.com/arm-x64/agregation-bibliography.git repo` et `git -c http.sslVerify=false clone --depth=10 --branch main https://github.com/arm-x64/agregation-bibliography-ie.git ie`. Têtes vérifiées indépendamment via GitHub, explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b`. `git -c http.sslVerify=false pull --ff-only origin work` à jour. Pas de changement de configuration persistant. Le CSV 325 signalé par Git à cause des fins de ligne est identique à son blob Git (3ff728177b312df828403a46cf3d3a284ac57e3d), hors lot. [Job 163617166251](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/52853610191/job/163617166251) à 22:31:49 UTC le 30 décembre, PASS, 2316 livres dont 1655 sans domaine.

## 07:00:28 UTC · SUCCESS

`bash scripts/tmp/prepare_pg17_export325.sh ../pg17 > ../dependencies.txt` (0). Extraction locale des paquets Debian 13 PostgreSQL 17.12 serveur et client. Aucune bibliothèque manquante selon ldd.

## 07:00:46 UTC · SUCCESS

`python3 -B scripts/review/subjects_328.py ../ie/client/catalogue.json > ../profile328.txt` (0). Instantané 326 contrôlé par SHA-256. Sur 2316 notices, 1655 NULL, aucune chaîne vide ou blanche, 230 libellés, dont 144 singletons. Lecture des rubriques Draw.io et des 28 titres du parcours 327 (22 sommets du 326 et les 6 ajouts). 13 domaines absents dans ce parcours. Aucune erreur.

## 07:02:43 UTC · SUCCESS

`python3 -B scripts/review/check_subjects_328.py ../ie/client/catalogue.json` (0). Relecture des 13 éditions de `data/review/domaines-328.csv` avec les sources indiquées, les guides 321–324 et le programme 2027. Correspondance des champs d’identité, 12 clés ISBN-13 valides et une absence conservée (756), rubriques Draw.io confirmées, cinq nœuds d’œuvre. X4 présente une coupure HTML du nom Shakarchi, X105 inverse l’ordre des auteurs et X5 est en anglais. Aucun changement de crédit. Empreinte du contenu canonique `1def80416f442c5f1d0f55e6bffa2b6d543c6f8dd19a975aff5230d3c372a0b6`. Aucune erreur.

## 07:04:41 UTC · SUCCESS

`bash scripts/bash/restore_328_test.sh ../pg17/usr/lib/postgresql/17/bin ../test328` (0). Pilote et scripts relus avant exécution. PostgreSQL 17.12 Debian, cluster local C.utf8 isolé, SCRAM, arrêté en sortie. Rapports conservés. Le pilote donne l’ordre des appels et les paramètres.

- SHA-256 du dump 326 validé, restauration transactionnelle, `sql/diagnostics/verify_326_catalogue.sql` et les 23 empreintes via `sql/diagnostics/reviewed_catalogue_fingerprints.sql` conformes. Application de `sql/data/327_study_paths.sql` et de ses inclusions. `scripts/tests/327_dependency_cycles.sql` avant et après le lot confirme les 32 liens (14 essentiels), les 80 couples, la profondeur 6 et les refus des cycles.
- `sql/data/328_subjects_preview.sql`, `328_subjects.sql`, `328_subjects_undo.sql` et `328_subjects.inc` avec CSV et manifeste 327. `scripts/tests/328_subjects.sql` contrôle les 13 changements, chaque autre champ et les 661 domaines existants. Aperçu identique à l’application, 674 domaines renseignés, 28 sur 28 dans le graphe. Les 21 empreintes hors book et book_record restent identiques. Les 23 sont restituées après annulation, puis les 23 du nouvel état après réapplication.
- `sql/10_validate_database.sql` donne `2316|32|14|2288|3088|0` et les disponibilités 563 / 1 / 1752. `sql/diagnostics/audit_metadata_final_checkpoint.sql` donne `2316|3088|3217|564|1236|1214|3876` et les mêmes empreintes des imports, citations et stocks. Export de contrôle avec `scripts/tests/328_explorer.sql`.
- Huit refus attendus (psql 3), empreintes intactes après chacun. Avant 327, double application, double annulation et, via `scripts/tests/328_reject.sql`, édition différente, ISBN papier substitué au numérique, source absente, domaine déjà rempli, domaine retouché avant annulation. Aucun échec inattendu.

## 07:04:56 UTC · SUCCESS

`node scripts/tests/328_explorer.mjs ../ie/client ../test328/catalogue.json` (0). Code de l’explorateur à 6adaa70, données exportées par le test local. Toutes les notices comparées au JSON 326, aucun autre écart. 1655 → 1642 sans domaine, 230 → 233 libellés, les 13 nouvelles entrées sont accessibles par libellé et par filtre large. Les domaines déjà renseignés des notices 3097 et 3207 à 3210 échappent toujours aux filtres larges. Aucune erreur.
