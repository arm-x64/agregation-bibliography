# Migration 326 · Six éditions imprimées

Base GitHub work `bcd60cf3903e4c10c196e7d92f24dc6a41caf0cd`. Tests locaux depuis la racine du dépôt, PostgreSQL 17.12, C.utf8, serveur privé avec SCRAM, arrêté en sortie. Chaque commande conserve son répertoire de résultats. Le pilote restaure `dump/agregation-enriched-2310-325.dump` après vérification SHA-256, puis exécute `sql/diagnostics/verify_325_catalogue.sql`, `scripts/tests/325_dependency_cycles.sql`, `sql/diagnostics/reviewed_catalogue_fingerprints.sql`, `sql/diagnostics/review_325_editions.sql` et `sql/diagnostics/review_326.sql`.

## 2026-12-30 19:56:35 UTC · SUCCESS

`bash scripts/bash/restore_326_test.sh ../pg17/usr/lib/postgresql/17/bin ../review326 --review-only`

Inspection initiale, code 0. Archive et 23 empreintes conformes. 68 couples, profondeur 6, 134 résultats pour la revue. Séquences des livres (3205, false) et des auteurs (1232, true). Seul homonyme trouvé, Aaron STRAUSS (914), notice 788. Aucune erreur ni alerte.

## 2026-12-30 19:59:48 UTC · SUCCESS

`bash scripts/bash/restore_326_test.sh ../pg17/usr/lib/postgresql/17/bin ../test326`

Cycle complet, code 0. Le pilote exécute `sql/data/326_candidates{_preview,,_undo}.sql` avec `326_{manifest,apply,check}.inc`, `scripts/tests/326_{apply,reject,later,sources}.sql`, `python3 -B scripts/tests/326_sources.py`, `sql/10_validate_database.sql`, `sql/diagnostics/audit_metadata_final_checkpoint.sql` et les contrôles ci-dessus.

Aperçu et application identiques, livres 3205–3210. Six paires ISBN valides, six lignes CSV identiques, sept relations comparées ligne à ligne pour les données antérieures et 14 empreintes inchangées. Validation `2316|24|8|2294|3088|0`, audit `2316|3088|3217|564|1236|1214|3876`, disponibilités 563 / 1 / 1752. Graphe 68 couples, profondeur 6, cycles refusés. Les 23 empreintes concordent après aperçu et annulation. Réapplication réussie. La notice indépendante 3211 et l’auteur 1244 survivent à la seconde annulation.

Huit refus intentionnels, code psql 3 et empreintes intactes après chacun. ISBN-10 déjà présent, double application, note modifiée, source modifiée, crédit manquant, source partagée, auteur partagé, seconde annulation. Aucune erreur inattendue ni alerte.
