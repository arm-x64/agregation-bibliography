# Publication depuis main · contrôles du 1er janvier 2027

Tests locaux sur les bases 47fabcf581330d55361afff6aa2cf7fbe3b4755a (données)
et d0ccb7ec2e216653f70a2c19ab14e0978e639b2f (explorateur, dossier voisin ie).
Heures de Paris (UTC+01). Aucun secret ni accès à D1.

## 08:37:54 · SUCCESS

Depuis ie, `LD_LIBRARY_PATH="$PWD/../pg17/usr/lib/x86_64-linux-gnu" bash scripts/project-release.sh ../data ../pg17/usr/lib/postgresql/17/bin && git diff --exit-code --stat -- client inputs`.
Code 0. PostgreSQL 17.12, base vierge arrêtée après contrôle du SHA-256 et
des empreintes via sql/diagnostics/reviewed_catalogue_fingerprints.sql.
scripts/prepare-exports.py a spécialisé scripts/export.sql et scripts/export-graph.sql.
Les deux projections, la fermeture de scripts/closure.sql, le manifeste et les
empreintes sont inchangés. SHA-256 des projections dans l’ordre catalogue, graphe.

```text
b7cecb2f4f8b013544e95714b42582f242a60de01891793004d4a25943947d09
bfdcffe9b2d1319375d3d1aa08356de3e21beebd52e8c9495a245e6d1a27b3ec
```

## 08:38:33 · SUCCESS

`python3 -B scripts/tests/catalogue_manifest_test.py && python3 -B scripts/review/catalogue_manifest.py && git diff --exit-code -- catalogue-latest.json dump && python3 -B scripts/review/catalogue_manifest.py --checkpoint 327 | cmp dump/catalogue-327.json -`

Code 0. Le test appelle le générateur dans tmp/catalog-manifest-_msrm_9l
(clone local de la fusion), y compris pour les refus attendus. Révisions des
sept archives 320 à 330 conservées, 327 et 330 identiques à l’octet près.
331 fictif limité au clone de test, fichier incomplet ignoré, fichiers non
suivis, recul, substitution de révision, condensat, effectif et historique
altérés refusés. Aucun changement dans dump/ ni dans le manifeste courant.

## 08:38:44 · SUCCESS

Depuis ie, `npm run build` (scripts/build.sh et scripts/bundle.mjs). Code 0,
20 ressources avant changement de branche. Avertissement npm sur la
configuration locale http-proxy.

## 08:39:09 · SUCCESS

`CURL_CA_BUNDLE="$CODEX_PROXY_CERT" python3 -B scripts/review/verify_330_live.py ../ie`.
Code 0. Lecture seule de invariant.fun et www.invariant.fun avant bascule.
Les deux domaines servent les mêmes projections que la restauration du 330,
2 320 notices, 3 221 sources, 38 liens, 90 couples, profondeur 6.

## 08:40:18 · SUCCESS

Depuis ie modifié, `npm run build && npm run validate && npm test && node .github/promotion/test.mjs`.
Code 0. scripts/build.sh, scripts/bundle.mjs, scripts/validate-artifact.mjs,
scripts/test-checkpoint.mjs, scripts/test.mjs, scripts/test-explorer.mjs,
scripts/test-account.mjs, scripts/test-access.mjs et scripts/test-koha.mjs.
20 ressources, 90 couples conformes à PostgreSQL, 630 mises en page,
6 tests de promotion réussis avec API simulée. Seul avertissement npm,
configuration locale http-proxy. Les erreurs HTTP IMT sont simulées.
