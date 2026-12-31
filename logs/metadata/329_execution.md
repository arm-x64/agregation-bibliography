# 329 · Quatre références de la revue 325

## Préparation locale, numéro provisoire 328

Le numéro 328 ci-dessous jusqu’à 07:06 désigne le brouillon local 2133b87, jamais publié. Le contrôle de branche a détecté le lot indépendant 3858513 avant la publication. Les deux exports provisoires sont exclus de la livraison. Le lot final 329 repart du 328 des domaines.

Base de développement et de test locale `b6a288efc998b5ca259d1c8be4e6b64d85ebe771`, branche work, 31 décembre 2026. Horaires UTC.

## 07:00:29 · FAILURE · historique amont

`python3 -B scripts/review/trace_328.py ../original` (Python 3, Git, clone TalalAlrawajfeh/mathematics-roadmap à a87e66a, diagramme local et CSV 325). Code 1, ValueError après 20 versions. Le filtre sur le seul nom Zill attrapait aussi une cellule hors périmètre. Première condition exécutée dans `inspect`, `if name.lower() in value.lower():`. Resserrer sur le couple pour Z58.

## 07:00:40 · SUCCESS · historique amont

`python3 -B scripts/review/trace_328.py ../original` (mêmes entrées). Code 0, 20 versions HTML/Draw.io. Z50 et Z58 depuis 5d2d4a1, nouveaux identifiants en 85c4b73. L4 et L6 depuis 46b39d6. Concordance amont, copie locale et CSV sur les quatre cellules. Aucun avertissement.

## 07:03:52–07:04:12 · SUCCESS · PostgreSQL 17.12 local

`bash scripts/bash/restore_328_test.sh ../pg/usr/lib/postgresql/17/bin ../test328` (code 0, cluster isolé arrêté). Le pilote conserve les commandes exactes des sous-tests, y compris les paramètres de chaque refus. Dépendances et résultats de cette exécution sur la base de test, avant commit du lot :

- SHA-256 du dump 326, restauration, `sql/diagnostics/verify_326_catalogue.sql`, `reviewed_catalogue_fingerprints.sql` et 23 empreintes conformes. Application de `sql/data/327_study_paths.sql`. `scripts/tests/327_dependency_cycles.sql` donne 80|6 avant, après et au retour. Empreinte du graphe 10ce3d2171857c37d9af3f6af188c7e8.
- `sql/data/328_candidates_preview.sql`, `scripts/tests/328_apply.sql` avec `sql/data/328_candidates.sql`, inclusions 326_manifest, 328_manifest, 328_apply et 328_check. Aperçu identique, notices 3211 à 3214, anciennes lignes conservées. `scripts/tests/328_sources.sql` et `scripts/tests/328_sources.py` valident les quatre lignes et les quatre couples ISBN.
- `sql/10_validate_database.sql` donne 2320|32|14|2292|3092|0, statuts 563 / 1 / 1756. `sql/diagnostics/audit_metadata_final_checkpoint.sql` donne 2320|3092|3221|564|1236|1222|3884. Les 14 empreintes hors tables et séquences enrichies sont identiques.
- Neuf refus attendus (psql 3, empreintes intactes), dont les cas de `scripts/tests/328_reject.sql` : ISBN-10 existant, double import, note ou source modifiée, crédit manquant, source partagée, auteur partagé, dépendance ajoutée, lot absent. `sql/data/328_candidates_undo.sql` restitue les 23 empreintes 327. Réapplication puis `scripts/tests/328_later.sql` confirme la conservation des ajouts ultérieurs. Aucun échec inattendu.

## 07:05:23 et 07:05:51 · SUCCESS · export et double restauration

Voir les journaux automatiques [export](329_draft_export_86AUEwPm.md) et [reconstruction](329_draft_export_ufrArhwF.md). Le premier dump est livré. La reconstruction vérifie aussi le premier fichier dans une autre base. Les deux passent `sql/diagnostics/verify_328_catalogue.sql`, le test des sources, les contrôles du graphe, la comparaison des 23 empreintes de chaque archive, des 21 empreintes stables entre exécutions et l’annulation après restauration. Les horodatages du lot et de ses quatre lignes varient. Les deux CSV restent protégés par SHA-256. L’exception Git pour le CSV 325 empêche la normalisation de ses fins de ligne CRLF sans changer un octet du fichier.

## 07:08:41–07:09:00 · SUCCESS · nouvelle base 3858513

`bash scripts/bash/restore_328_test.sh ../pg/usr/lib/postgresql/17/bin ../subjects328` (script des domaines, PostgreSQL 17.12 local, code 0). Dépendances et commandes dans le pilote de 3858513. Les 13 changements, les 21 empreintes protégées, le graphe (80|6), huit refus attendus et l’annulation suivie de réapplication sont validés. Aucune erreur inattendue. Le lot des quatre imprimés porte désormais le numéro 329 et exige cette nouvelle base.

## 07:09:46 · SUCCESS · historique, lot 329

`python3 -B scripts/review/trace_329.py ../original` (3858513, code 0). Le clone amont complet à a87e66a, la copie locale et le CSV 325 confirment les quatre libellés, identifiants et parents. 20 versions, aucune erreur.

## 07:09:42 et 07:10:08 · SUCCESS · version finale 329

[Export](329_export_pzXLNj1N.md) puis [reconstruction indépendante](329_export_MKMGuZOP.md), commandes et horaires UTC dans les deux journaux. Base 3858513, PostgreSQL 17.12 local, codes 0. Le pilote `scripts/bash/restore_329_test.sh` applique 327 puis les 13 changements contrôlés de `scripts/tests/328_subjects.sql` avant le lot 329. Empreinte de book avant ajout 6087c8f152a26fdc800af7073c390e06.

Contrôles `scripts/tests/329_apply.sql`, `329_sources.sql`, `329_sources.py`, `329_reject.sql`, `329_later.sql`, scripts 329 de sql/data et `sql/diagnostics/verify_329_catalogue.sql` réussis. Anciennes lignes préservées, ISBN et 4 sources conformes, 678 domaines renseignés, 32 liens et 80 couples. Validation 2320|32|14|2292|3092|0, audit 2320|3092|3221|564|1236|1222|3884. Neuf refus attendus par exécution, comme pour le brouillon. Aucune erreur inattendue. Chaque restauration a retrouvé les 23 empreintes de son archive et après annulation les 23 du catalogue 328. Comparaison des 21 empreintes stables réussie. SHA-256 du dump retenu `33b40560a49f36cca99dc9dd3a582d292ae47a7bcf34bbaaf91d591a8d31d068`.

## 07:11:33 · SUCCESS · manifeste

`python3 -B scripts/review/catalogue_manifest.py` sur work synchronisé à a406fba72ef3da1d9e4dd16e5979bdef10d726ad, environnement local. Code 0 sans avertissement. Manifeste du checkpoint 329 généré à partir du dump, de son SHA-256 et des empreintes versionnées, 2 320 notices. L’arbre Git publié est identique à l’arbre testé.

Le workflow GitHub a publié le même manifeste dans 66b508490c3eac1ca5645de4020205784cbf931c. Comparaison Git sans différence. Seul le journal reste à publier.
