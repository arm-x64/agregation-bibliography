# Migration 327 · Prérequis des six éditions du lot 326

Base GitHub `work` à `32ef01ebbbd1c85d6a1015eb40bf3d53101c6bd1`. Les heures sont celles de Paris (UTC+01:00). Essais locaux depuis la racine du dépôt.

## 2026-12-31 02:41 +01:00 · PARTIAL

Accès Git et disponibilité de PostgreSQL, environnement de développement. `git ls-remote https://github.com/arm-x64/agregation-bibliography.git refs/heads/work` a échoué (certificat non reconnu). Lecture de la tête par le connecteur GitHub et copie locale par `git clone --no-hardlinks --branch work ../e18013361e88/repo repo` depuis le répertoire parent. Le miroir désigne la même révision. Contrôle des identifiants Git des fichiers utilisés et du README via GitHub. Le CSV historique apparaît modifié avec les règles de fin de ligne du dépôt, mais ses octets CRLF ont le SHA-256 attendu. Il reste hors du diff. `/workspace/scratch/ee33aeb4cbd4/pg17/usr/lib/postgresql/17/bin/postgres --version` indique PostgreSQL 17.12. Aucun script métier exécuté à cette étape.

## 2026-12-31 02:44:52 +01:00 · SUCCESS

`bash scripts/bash/restore_327_test.sh /workspace/scratch/ee33aeb4cbd4/pg17/usr/lib/postgresql/17/bin ../test327`

Code 0. Pilote relu avant exécution sur PostgreSQL 17.12, C.utf8, serveur local privé avec SCRAM, arrêté en sortie. Rapports conservés. Le pilote contient les paramètres et l’ordre des appels. Aucun accès à une base distante.

- Restauration de `dump/agregation-enriched-2316-326.dump` après validation du SHA-256 `e500b00e36a3e54da12f28633e69818e3f42abf76848d8e45167ae01e4e47142`. Contrôles `sql/diagnostics/verify_326_catalogue.sql`, `scripts/tests/325_dependency_cycles.sql` et `sql/diagnostics/reviewed_catalogue_fingerprints.sql` conformes. 68 couples, profondeur 6 et 23 empreintes identiques à la publication.
- `sql/data/327_study_paths{_preview,,_undo}.sql` avec `327_apply.inc`, `327_dependencies.inc`, `325_prior.inc` et les manifestes 321 à 325. Huit lignes identiques entre aperçu et application. `scripts/tests/327_dependency_cycles.sql` confirme les 24 anciennes lignes, les huit liens, les profondeurs, l’ordre, les 80 couples et les refus de cycles par insertion et modification. Profondeur maximale 6.
- `sql/10_validate_database.sql` donne `2316|32|14|2288|3088|0` et les disponibilités 563 / 1 / 1752. `sql/diagnostics/audit_metadata_final_checkpoint.sql` donne `2316|3088|3217|564|1236|1214|3876` avant et après. Les 22 empreintes hors dépendances sont inchangées. Nouvelle empreinte `dependency|32|10ce3d2171857c37d9af3f6af188c7e8`. Les 23 empreintes correspondent au 326 après aperçu et annulation, puis au 327 après réapplication.
- Onze refus intentionnels, code psql 3 et empreintes intactes après chacun. `scripts/tests/327_reject.sql` couvre note antérieure, édition, ISBN, provenance, conflit, déclencheur désactivé et cycle. Le pilote vérifie aussi la double application et la double annulation. `scripts/tests/321_undo_fixture.sql` crée un lien indépendant préservé. `scripts/tests/327_undo_fixture.sql` vérifie les deux derniers refus, note retouchée puis ligne absente. Aucune erreur inattendue ni alerte.
