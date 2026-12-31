# 330 · Journal du graphe des notices 3211 à 3214

Base de travail `5700b50ca499f9ee509c1228d9934e79f42eb0cf`, branche `work`. Horodatage UTC de l’environnement de test.

## 31 décembre 2026 à 10 h 02 min 26 s UTC · FAILURE

Test local PostgreSQL 17.12. Commande `LD_LIBRARY_PATH="$PWD/../pg17/lib/x86_64-linux-gnu" bash scripts/bash/restore_330_test.sh ../pg17/lib/postgresql/17/bin ../test330`. Code 1. SHA-256 du dump correct et initialisation réussie. Le serveur ne peut pas créer le socket Unix dans le répertoire de travail (`Operation not permitted`). Aucune restauration ni exécution SQL. Répertoire conservé. Pour le nouvel essai, reprise de la boucle locale avec SCRAM du pilote 327. Voici les options du premier essai, avant ce changement dans `scripts/bash/restore_330_test.sh`.

```bash
[[ $out != *"'"* ]] || exit 2
mkdir "$out"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST="$out" PGPORT=55450 PGUSER=postgres PGTZ=UTC LC_ALL=C
name=agregation-enriched-2320-329
(cd dump && sha256sum -c "$name.dump.sha256")
"$pg/postgres" --version | grep -F ' 17.'
"$pg/initdb" -D "$out/data" -U postgres --locale=C.utf8 --auth-local=trust \
    --auth-host=reject > "$out/init.log"
"$pg/pg_ctl" -D "$out/data" -l "$out/server.log" \
    -o "-h '' -k '$PGHOST' -p $PGPORT -c jit=off" -w start
```

Le premier essai n’exportait pas `PGPASSWORD` après le piège de sortie.

## 31 décembre 2026 de 10 h 02 min 50 s à 10 h 03 min 28 s UTC · SUCCESS

Test local PostgreSQL 17.12 Debian, locale C.utf8, port 55450. Commande `LD_LIBRARY_PATH="$PWD/../pg17/lib/x86_64-linux-gnu" bash scripts/bash/restore_330_test.sh ../pg17/lib/postgresql/17/bin ../test330b`. Code 0, serveur arrêté. Le [pilote complet](../../scripts/bash/restore_330_test.sh) conserve les invocations psql et options exactes, avec arrêt sur erreur. Aucun accès à une base distante.

| Étape exécutée par le pilote | Résultat observé |
| --- | --- |
| SHA-256, restauration de `dump/agregation-enriched-2320-329.dump`, `sql/diagnostics/verify_329_catalogue.sql`, `scripts/tests/327_dependency_cycles.sql` | SUCCESS, 23 empreintes identiques, 80 couples, profondeur 6. |
| `scripts/tests/330_reject.sql` avec `sql/data/330_apply.inc` | SUCCESS, 8 refus attendus (psql 3). Lien 327 modifié, édition 3213 modifiée, réserve 3214 supprimée, source 3214 supprimée, crédit Cullen retiré, ISBN 1096 effacé, déclencheur désactivé et lien concurrent. Empreintes du 329 intactes après chaque refus. |
| `sql/data/330_study_paths_preview.sql`, puis `sql/data/330_study_paths.sql` | SUCCESS, 23 empreintes après aperçu identiques au 329. Six lignes identiques entre aperçu et application. Inclus dans les deux cas, manifestes 326 et 329, contrôle 329, `330_prior.inc` et `330_dependencies.inc`. |
| `scripts/tests/330_dependency_cycles.sql` et `sql/10_validate_database.sql` | SUCCESS, 38 liens dont 19 essentiels, 90 couples, profondeur 6, aucun cycle. Insertion et mise à jour cycliques refusées. Sortie `2320\|38\|19\|2288\|3092\|0` et trois lignes de disponibilité. |
| `sql/diagnostics/audit_metadata_final_checkpoint.sql` et `sql/diagnostics/reviewed_catalogue_fingerprints.sql` | SUCCESS, audit identique, 2 320 notices, 3 092 lignes importées, 3 221 citations, 564 stocks, 1 236 exemplaires, 1 222 auteurs, 3 884 crédits. 22 empreintes inchangées hors graphe. Dépendances après application et rejeu, `38\|a60adeeb2127f16450779b7d65152e78`. |
| Réapplication, `sql/data/330_study_paths_undo.sql`, seconde annulation, rejeu | SUCCESS, réapplication et seconde annulation refusées (psql 3). Retour exact aux 23 empreintes du 329 puis reproduction des 23 du 330. |
| `scripts/tests/330_undo_fixture.sql`, `scripts/tests/321_undo_fixture.sql` et annulation sur copies séparées | SUCCESS, 3 refus attendus (psql 3), note modifiée, type changé ou ligne manquante. Chaque copie conserve toutes ses empreintes. Le lien étranger au lot survit à l’annulation, comparaison avec une seconde restauration du 329 augmentée du seul lien témoin. |

Les refus ont été contrôlés par leur message et leur code. Aucun échec inattendu lors de ce deuxième essai.
