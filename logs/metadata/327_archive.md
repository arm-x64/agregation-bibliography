# Archive historique 327 et synchronisation de l’explorateur

## 2026-12-31 10:24 +01:00 · PARTIAL

Préparation locale. Les premiers accès Git HTTPS sans le certificat du proxy ont échoué (chaîne de certificats). Avec `GIT_SSL_CAINFO="$SSL_CERT_FILE"`, clones de `arm-x64/agregation-bibliography:work` et de `arm-x64/agregation-bibliography-ie:main`, puis `git pull --ff-only origin work` à jour. `git push --dry-run origin HEAD:work` sans identifiant Git local, publication prévue via le connecteur GitHub. Aucun serveur distant modifié.

- Base `584d3d39ac99fa14cd872526fd7c3db2b7a39dab` déjà au 329. Migration 327 de `b6a288efc998b5ca259d1c8be4e6b64d85ebe771`. Conserver le manifeste courant.
- Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` au 326. Tester la projection historique hors ligne et séparément le manifeste actif.

## 2026-12-31 09:26:15 UTC · SUCCESS

Génération du manifeste historique après publication des trois fichiers sur work. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`.

`python3 -B scripts/review/catalogue_manifest.py --checkpoint 327 > dump/catalogue-327.json`

Code 0. Manifeste 327 généré à partir du commit des trois fichiers avec le SHA-256 contrôlé.

## 2026-12-31 09:26:16 UTC · SUCCESS

Contrôle du mode automatique. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`.

`python3 -B scripts/review/catalogue_manifest.py --stdout > ../latest-check.json && cmp catalogue-latest.json ../latest-check.json`

Code 0. Manifeste 329 identique octet pour octet, aucune rétrogradation.

## 2026-12-31 09:26:32 UTC · SUCCESS

Projection 327 via scripts/prepare-exports.py, export.sql, export-graph.sql, closure.sql et reviewed_catalogue_fingerprints.sql. Le répertoire isolé source327 présente dump/catalogue-327.json sous le nom catalogue-latest.json, avec les répertoires dump et sql du dépôt. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie327).

`bash scripts/project-release.sh ../source327 /workspace/scratch/ce134fb6cb57/pg/usr/lib/postgresql/17/bin`

Code 0. SHA-256 vérifié, restauration PostgreSQL 17.12 depuis template0, empreintes conformes et fichiers JSON produits.

## 2026-12-31 09:26:33 UTC · SUCCESS

Checkpoint 327 · scripts/build.sh et scripts/bundle.mjs. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie327).

`npm run build`

Code 0. Worker construit avec les deux projections.

## 2026-12-31 09:26:34 UTC · SUCCESS

Checkpoint 327 · scripts/validate-artifact.mjs. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie327).

`npm run validate`

Code 0. Module ESM valide, export fetch disponible.

## 2026-12-31 09:26:49 UTC · SUCCESS

Checkpoint 327 · scripts/test-{checkpoint,explorer,account,access,koha}.mjs et scripts/test.mjs. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie327).

`npm test`

Code 0. Six suites réussies, dont la comparaison de la fermeture SQL et du graphe JavaScript.

## 2026-12-31 09:26:54 UTC · SUCCESS

Projection 329 via scripts/prepare-exports.py, export.sql, export-graph.sql, closure.sql et reviewed_catalogue_fingerprints.sql. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie).

`bash scripts/project-release.sh ../bib /workspace/scratch/ce134fb6cb57/pg/usr/lib/postgresql/17/bin`

Code 0. SHA-256 vérifié, restauration PostgreSQL 17.12 depuis template0, empreintes conformes et fichiers JSON produits.

## 2026-12-31 09:26:55 UTC · SUCCESS

Checkpoint 329 · scripts/build.sh et scripts/bundle.mjs. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie).

`npm run build`

Code 0. Worker construit avec les deux projections.

## 2026-12-31 09:26:57 UTC · SUCCESS

Checkpoint 329 · scripts/validate-artifact.mjs. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie).

`npm run validate`

Code 0. Module ESM valide, export fetch disponible.

## 2026-12-31 09:27:04 UTC · FAILURE

Checkpoint 329 · scripts/test-{checkpoint,explorer,account,access,koha}.mjs et scripts/test.mjs. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie).

`npm test`

Code 1. Échec, voir diagnostic ci-dessous.

```text
record rendering and edition isolation
PASS: all 80 reachability pairs identical to the PostgreSQL book_closure view
PASS: both directions and scopes, multi-goal ordering, local progress and export
node:internal/modules/run_main:107
    triggerUncaughtException(
    ^

AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:
+ actual - expected

+ 'Analyse fonctionnelle'
- null

    at file:///workspace/scratch/2a7ece77d5ee/ie/scripts/test-explorer.mjs:152:8
    at ModuleJob.run (node:internal/modules/esm/module_job:561:25)
    at async node:internal/modules/esm/loader:647:26
    at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:101:5) {
  generatedMessage: true,
  code: 'ERR_ASSERTION',
  actual: 'Analyse fonctionnelle',
  expected: null,
  operator: 'strictEqual',
  diff: 'simple'
}

Node.js v24.24.0

```

## 2026-12-31 09:27:48 UTC · SUCCESS

Contrôle témoin 326 · scripts/build.sh et scripts/bundle.mjs. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie326).

`npm run build`

Code 0. Worker construit.

## 2026-12-31 09:28:03 UTC · SUCCESS

Régression 327 après correction de scripts/test-explorer.mjs (blob 2290cf6). Scripts du package test, même commande que la synchronisation. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie327).

`npm test`

Code 0. Les six suites sont passées, y compris la conservation du domaine officiel et la personnalisation locale. Avertissement de configuration npm http-proxy sans impact sur le résultat.

## 2026-12-31 09:28:04 UTC · SUCCESS

Régression 329 après correction de scripts/test-explorer.mjs (blob 2290cf6). Scripts du package test, même commande que la synchronisation. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie).

`npm test`

Code 0. Les six suites sont passées, y compris la conservation du domaine officiel et la personnalisation locale. Avertissement de configuration npm http-proxy sans impact sur le résultat.

## 2026-12-31 09:28:07 UTC · SUCCESS

Régression 326 après correction de scripts/test-explorer.mjs (blob 2290cf6). Scripts du package test, même commande que la synchronisation. Environnement local de test, source `672196ddc7c3d0009d07369c8ca84b8c54d7ddb6`. Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` (ie326).

`npm test`

Code 0. Les six suites sont passées, y compris la conservation du domaine officiel et la personnalisation locale. Avertissement de configuration npm http-proxy sans impact sur le résultat.

## 2026-12-31 09:28:19 UTC · SUCCESS

Sur la base 672196d, `sha256sum -c *.dump.sha256` dans `dump/` a validé les sept archives accompagnées d’une somme de contrôle. Les archives antérieures et le journal global n’ont pas changé. `cmp ../ie327/inputs/catalogue-latest.json dump/catalogue-327.json` et `cmp ../ie327/inputs/catalogue.fingerprints.txt dump/agregation-enriched-2316-327.fingerprints.txt` conformes. La [publication automatique du manifeste](https://github.com/arm-x64/agregation-bibliography/actions/runs/52939367347) a réussi sur GitHub.

La projection 327 a passé les six suites avant toute adaptation du test. 2 316 notices, 3 217 citations, 28 ouvrages reliés, 14 liens essentiels, 18 recommandés, profondeur 6. Les 80 couples JavaScript correspondent à la vue SQL et les 553 mises en page testées passent. Le résultat du second export et la vérification séparée du fichier publié figurent dans [le journal de rejeu](327_export_YUUaIioe.md). La somme SHA-256 du rejeu diffère, les 23 empreintes sont identiques.

Le 329 a 2 320 notices et 3 221 citations. La notice 3007 a reçu le domaine « Analyse fonctionnelle » au 328. Le test de personnalisation exigeait encore une valeur nulle. Le contrôle révisé capture la valeur officielle avant l’application du domaine privé, puis vérifie la conservation de cette valeur et l’affichage du domaine personnalisé. Les commandes npm ont émis un avertissement de configuration locale `http-proxy`. Les vérifications du Worker sont locales, sans connexion à Cloudflare.

## 2026-12-31 09:28:49 UTC · SUCCESS

[Diff du test de compatibilité](https://github.com/arm-x64/agregation-bibliography-ie/commit/a7d80f0372c89a31acdd9fef140acc1c3b3cef2c) publié séparément sur `infra/catalogue-327-subject-compatibility`. [CI de cette branche](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/52939785837) sur les données du 326. Aucune projection historique imposée à main. Le manifeste amont conserve la version 329. `git pull --ff-only origin work` confirme la base 672196d avant publication du manifeste historique.
