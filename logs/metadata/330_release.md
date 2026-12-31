# 330 · Vérification de la publication

Environnement local de test, PostgreSQL 17.12 et Node 24. Archive publiée dans `fb4966cf7116c8d4f2428e168db90c9c3a009ff6`. Le [workflow du manifeste](https://github.com/arm-x64/agregation-bibliography/actions/runs/52983229365) a réussi. Le répertoire repo désigne la racine du catalogue, explorer celle de arm-x64/agregation-bibliography-ie (base `0ca89d0e66fc630dbfd69bac496946ff9d5782d0`).

Les deux exports utilisent `LD_LIBRARY_PATH="$PWD/../pg17/lib/x86_64-linux-gnu"` pour libpq. Voir les [contrôles de l’archive](330_export_WR8rgEhO.md) et le [rejeu indépendant](330_export_UJNKS6fT.md).

## 2026-12-31 14:38:40 UTC

Manifeste publié dans bcfc89b et SHA-256 vérifiés sur les fichiers Git.

Commande depuis repo — `python3 -B scripts/review/catalogue_manifest.py --stdout > ../manifest330.json && cmp catalogue-latest.json ../manifest330.json && cat ../manifest330.json`. SUCCESS (code 0).

```text
{
  "schema_version": 1,
  "checkpoint": 330,
  "archive": "dump/agregation-enriched-2320-330.dump",
  "sha256": "6ead5a84642c6524e72957e24a996c7eabec27b94d66fe09939f310f7ea3e4cc",
  "fingerprints": "dump/agregation-enriched-2320-330.fingerprints.txt",
  "books": 2320,
  "postgresql_major": 17,
  "published_at": "2026-12-31T14:37:48Z",
  "source_commit": "fb4966cf7116c8d4f2428e168db90c9c3a009ff6"
}
```

## 2026-12-31 14:38:45 UTC

Restauration et comparaison des empreintes. Génération par scripts/prepare-exports.py des requêtes issues de scripts/export.sql et scripts/export-graph.sql, puis scripts/closure.sql.

Commande depuis explorer — `LD_LIBRARY_PATH="$PWD/../pg17/lib/x86_64-linux-gnu" bash scripts/project-release.sh ../repo ../pg17/lib/postgresql/17/bin`. SUCCESS (code 0).

```text
/workspace/scratch/e8b995149664/repo/dump/agregation-enriched-2320-330.dump: OK
pg_restore (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1)
waiting for server to start.... done
server started
b7cecb2f4f8b013544e95714b42582f242a60de01891793004d4a25943947d09  client/catalogue.json
bfdcffe9b2d1319375d3d1aa08356de3e21beebd52e8c9495a245e6d1a27b3ec  client/graph.json
waiting for server to shut down.... done
server stopped
```

## 2026-12-31 14:38:47 UTC

Validation locale des projections 330 de l’explorateur.

Commande depuis explorer — `npm run build`. SUCCESS (code 0).

```text
npm warn Unknown env config "http-proxy". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.

> build
> bash scripts/build.sh

Worker assembled with 20 client assets and schema migrations.
```

## 2026-12-31 14:38:48 UTC

Validation locale des projections 330 de l’explorateur.

Commande depuis explorer — `npm run validate`. SUCCESS (code 0).

```text
npm warn Unknown env config "http-proxy". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.

> validate
> node scripts/validate-artifact.mjs

Artifact is valid ESM and exports default.fetch
```

## 2026-12-31 14:39:00 UTC

Validation locale des projections 330 de l’explorateur.

Commande depuis explorer — `npm test`. SUCCESS (code 0).

```text
egistration, validation, duplicate handling, salted credentials and independent ChatGPT accounts
PASS: saved edition, private book, edited prerequisite, goal order, read progress, logout, reauthentication and expiry
PASS: account rate limits, two sign-in and sign-out options
PASS: 566 checked ISBNs, 1754 title defaults, ISBN-10 X, checksum and URL encoding
IMT API koha ok records=1 locations=4
IMT API koha ok records=1 locations=1
IMT API koha ok records=1 locations=1
PASS: public Koha REST filters, ISBN-10/13, grouped editions, availability signals, no fabricated due date
IMT API koha non-api
IMT API sudoc ok records=1 locations=3
IMT API koha ok records=0 locations=0
IMT API sudoc ok records=0 locations=0
IMT API koha unconfirmed-match
IMT API sudoc ok records=0 locations=0
IMT API koha http-403
IMT API sudoc sru-envelope
IMT API koha http-403
IMT API sudoc sru-diagnostic
IMT API koha http-403
IMT API sudoc non-api
IMT API koha http-403
IMT API sudoc redirect
PASS: SRU fallback, RCR, edition checks, escaped data, no loan status inferred, service failures distinct from empty results
```

## 2026-12-31 14:40:24 UTC

Contrôle HTTPS en lecture seule des deux domaines de production, manifeste bcfc89b et projections locales 330.

Commande depuis repo — `python3 -B scripts/review/verify_330_live.py ../explorer`. FAILURE (code 1).

```text
Validated local projections {'catalogue.json': 'b7cecb2f4f8b013544e95714b42582f242a60de01891793004d4a25943947d09', 'graph.json': 'bfdcffe9b2d1319375d3d1aa08356de3e21beebd52e8c9495a245e6d1a27b3ec'}
invariant.fun failed — invariant.fun deployed checkpoint 329
www.invariant.fun failed — www.invariant.fun deployed checkpoint 329
```

## 2026-12-31 14:41:13 UTC

Régression en mode test sur la version publiée fb4966c. Les erreurs attendues sont contrôlées par message, code et comparaison des empreintes.

Commande depuis repo — `LD_LIBRARY_PATH="$PWD/../pg17/lib/x86_64-linux-gnu" bash scripts/bash/restore_330_test.sh ../pg17/lib/postgresql/17/bin ../test330-release`. SUCCESS (code 0).

```text
agregation-enriched-2320-329.dump: OK
postgres (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1)
waiting for server to start.... done
server started
2320|3092|3221|564|1236|1222|3884
80|6
psql:sql/data/330_prior.inc:16: ERROR:  330: missing or edited prior dependency
psql:sql/data/329_check.inc:23: ERROR:  329: missing or edited batch data
psql:sql/data/329_check.inc:23: ERROR:  329: missing or edited batch data
psql:sql/data/329_check.inc:23: ERROR:  329: missing or edited batch data
psql:sql/data/329_check.inc:23: ERROR:  329: missing or edited batch data
psql:sql/data/330_apply.inc:22: ERROR:  330: catalogue or prerequisite edition mismatch
psql:sql/data/330_apply.inc:22: ERROR:  330: expected graph 329 with active cycle protection
psql:sql/data/329_check.inc:23: ERROR:  329: additional references to batch
90|6
2320|38|19|2288|3092|0
Mathematics|AVAILABLE|563
Mathematics|COUNT_UNKNOWN|1
Mathematics|MUST_BUY|1756
2320|38|19|2288|3092|0
dependency|38|a60adeeb2127f16450779b7d65152e78
psql:sql/data/329_check.inc:23: ERROR:  329: additional references to batch
psql:sql/data/330_study_paths_undo.sql:14: ERROR:  330: missing or edited dependency, undo cancelled
Preview, application, protected data, undo and replay OK
psql:sql/data/330_study_paths_undo.sql:14: ERROR:  330: missing or edited dependency, undo cancelled
psql:sql/data/330_study_paths_undo.sql:14: ERROR:  330: missing or edited dependency, undo cancelled
psql:sql/data/330_study_paths_undo.sql:14: ERROR:  330: missing or edited dependency, undo cancelled
Unrelated row preserved, edited and incomplete batches protected
waiting for server to shut down...... done
server stopped
```

## 2026-12-31 14:42 UTC · Publication

Le premier contrôle public a trouvé le 329 avant le déploiement. L’archive du commit distant fb4966c correspond à l’archive vérifiée (453 142 octets, SHA-256 `6ead5a84642c6524e72957e24a996c7eabec27b94d66fe09939f310f7ea3e4cc`). Le [commit de l’explorateur](https://github.com/arm-x64/agregation-bibliography-ie/commit/bbc3ea294d9b615568983fc8f941db4d2e75d90b) contient les cinq fichiers comparés à la génération locale. Le [README et le guide](https://github.com/arm-x64/agregation-bibliography/commit/448f632a85fe7811b9e302a16860658cbf05f107) décrivent la restauration du 330 et l’accès au 329.

## 2026-12-31 14:43:02 UTC

Contrôle HTTPS en lecture seule des deux domaines de production, manifeste bcfc89b et projections locales 330.

Commande depuis repo — `python3 -B scripts/review/verify_330_live.py ../explorer`. SUCCESS (code 0).

```text
Validated local projections {'catalogue.json': 'b7cecb2f4f8b013544e95714b42582f242a60de01891793004d4a25943947d09', 'graph.json': 'bfdcffe9b2d1319375d3d1aa08356de3e21beebd52e8c9495a245e6d1a27b3ec'}
invariant.fun OK 330 | 2320 books | 3221 sources | 38 edges | 90 pairs | depth 6
www.invariant.fun OK 330 | 2320 books | 3221 sources | 38 edges | 90 pairs | depth 6
```

## 2026-12-31 14:43 UTC · SUCCESS

[CI de l’explorateur](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/52983804702) et [déploiement Cloudflare](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/52983804731) réussis. Le workflow s’appelle « Deploy Cloudflare staging ». Le contrôle indépendant ci-dessus confirme que les deux domaines de production servent le catalogue et le graphe attendus. Les requêtes directes sur [/api/publication](https://invariant.fun/api/publication) et [www](https://www.invariant.fun/api/publication) sans paramètre confirment également le 330, le commit fb4966c et `updateAvailable=false`.
