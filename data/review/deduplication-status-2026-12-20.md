# Statut du dédoublonnage — 20 décembre 2026

Étape 142 — [Bailly-Maître](../../logs/142_bailly_test.md). Exécuter `verify 142_bailly` après 141. L’audit compte 100 paires, 72 groupes et 160 fiches distinctes. Hors Allaire, 99 paires restent à examiner à partir de 487–2570.

Étape 141 — [Artin](../../logs/141_artin_test.md). Exécuter `verify 141_artin` après 140. L’audit compte 101 paires, 73 groupes et 162 fiches distinctes. Hors Allaire, 100 paires restent à examiner à partir de 486–963.

Étape 140 — [Aribaud et Vauthier](../../logs/140_aribaud_test.md). Exécuter `verify 140_aribaud` après 139. L’audit compte 102 paires, 74 groupes et 164 fiches distinctes. Hors Allaire, 101 paires restent à examiner à partir de 483–2560.

Décision après 139 — [Allaire](holds-after-dantzer.md). Conserver séparément 450 (papier) et 962 (numérique). Aucun changement en base. Sur les 103 paires détectées, 102 restent à examiner, à partir de 464–2548.

Étape 139 — [Rombaldi](../../logs/139_rombaldi_test.md). Exécuter `verify 139_rombaldi` après 138. Le catalogue contient 2 367 fiches. Le nouvel audit trouve 103 paires, 75 groupes et 166 fiches distinctes, sans paire à ISBN équivalents.

Étape 138 — [Hauchecorne](../../logs/138_hauchecorne_test.md). Exécuter `verify 138_hauchecorne` après 137. Le catalogue contient 2 368 fiches. Le nouvel audit trouve 104 paires, 76 groupes et 168 fiches distinctes, sans paire à ISBN équivalents.

Étape 137 — [Demazure](../../logs/137_demazure_test.md). Exécuter `verify 137_demazure` après 136. Les fiches 607 (2008) et 1970 (1997) restent séparées. Il reste 106 paires à examiner sur les 109 initiales.

Étape 136 — [Berger](../../logs/136_berger_test.md). Exécuter `verify 136_berger` après 135. Les fiches 1129 (1977) et 509 (1990) restent séparées. Il reste 107 décisions sur les 109 paires initiales.

Étape 135 après Dantzer — [Amar et Matheron](../../logs/135_amar_test.md). Conserver 453 et 2994 séparément. Une décision sur les 109 rapprochements du contrôle précédent, 108 autres paires. Pour reproduire, utiliser le mode `verify 135_amar` après final134.

Contrôle sur `3bd11ec` avec PostgreSQL 17.12. Les [109 paires réexaminées](holds-after-dantzer.md) restent ouvertes. Sur 262 liens, le repérage propose 258 pages PDF, deux passages HTML et deux citations à retrouver dans une version complète d’AgregMaster. Aucun changement de données.

> **État après Dantzer, work à 457fceb.** PostgreSQL 17.12, 2 369 fiches, 3 082 imports, 3 211 liens, 564 lignes de stock, 1 236 exemplaires quantifiés et une quantité inconnue. Zéro dépendance. [109 paires ouvertes, 80 groupes, 177 fiches](holds-after-dantzer.md), aucune paire à ISBN équivalents. Les étapes 131 à 134 conservent huit liens et dix exemplaires. Depuis le bilan Caldero, exécuter review_print_cases.sh en mode verify pour 131_ralston, 132_lang, 133_tenenbaum et 134_dantzer, puis final134 et audit_tauvel_checkpoint.sh.

## Bilans antérieurs

> **Après Reinhardt, work à d7faffe.** 2 401 fiches sur PostgreSQL 17.12. Les trois fusions 109 à 111 conservent huit liens et deux exemplaires. Les groupes Berger et Rombaldi passent chacun de trois paires à une. Catalogue complet avec 3 082 imports, 3 211 liens, 564 lignes de stock, 1 236 exemplaires quantifiés, une quantité inconnue et zéro dépendance. Pour reproduire après Demazure, utiliser verify pour 109_rombaldi, 110_berger et 111_reinhardt dans cet ordre, puis final111 et les audits.
>
> [135 paires restantes](holds-after-reinhardt.md), 102 groupes, 223 fiches et zéro paire à ISBN équivalents.

> **Après Demazure, work à df8a35b.** 2 404 fiches sur PostgreSQL 17.12. Les huit fusions 101 à 108 conservent 25 liens et deux exemplaires. Le catalogue garde 3 082 imports, 3 211 liens, 564 lignes de stock, 1 236 exemplaires quantifiés, une quantité inconnue et zéro dépendance. Le contrôle final108 confirme les 38 retraits depuis Dugac et la stabilité de Dumas.
>
> [140 paires ouvertes](holds-after-demazure.md), 103 groupes, 227 fiches et aucune paire à ISBN équivalents. [Index PDF des 150 paires de départ](pdf-index-150.md). Deux paires supplémentaires disparaissent parce que les trois fiches de chacun des groupes Amar et Demazure sont désormais réduites à deux. Rejouer après Perrin les cas 101 à 108 dans l’ordre numérique en mode verify, puis final108 et les audits.

> **Actualisation après Perrin, work à 0fc54e4.** Les scripts 71 à 100 ont retiré 30 fiches sur la copie PostgreSQL 17, soit **2 412 fiches**. Les 25 fiches conservées réunissent 88 liens et 46 exemplaires. Catalogue entier inchangé pour les 3 082 imports, 3 211 liens, 564 lignes d’inventaire (1 236 exemplaires quantifiés et une quantité inconnue) et zéro dépendance. Le contrôle final confirme aussi la fiche 1045 de Dumas, son crédit, son lien, sa citation brute et son exemplaire.
>
> [150 paires encore ouvertes, 109 groupes et 241 fiches](holds-after-perrin.md). Aucune paire à ISBN équivalents. Voir les [rapports individuels](../../logs/) et le [journal des exécutions](../../logs/execution_log.md). Pour reproduire cette étape, reprendre après Dubuc sur la copie de test et exécuter les cas 71 à 100 dans l’ordre numérique avec le mode verify de scripts/bash/review_print_cases.sh, puis final100 et les audits ci-dessous.

## Point de départ historique après Dubuc

Périmètre : catalogue de test PostgreSQL 17 après la fusion Dubuc (`2283873` sur `work`).

| Mesure | Résultat |
| --- | ---: |
| Fiches dans le catalogue de test | 2 442 |
| Fiches en moins depuis le point de départ (2 496) | 54 |
| Paires candidates | 181 |
| Groupes de fiches reliées par au moins une paire candidate | 134 |
| Fiches distinctes dans ces groupes | 294 |
| Paires à ISBN équivalents | 0 |

## Ce que comptent les trois chiffres

- **181 paires candidates** : 181 rapprochements entre deux fiches, signalés par l’audit. A–B et B–A ne font qu’une paire. Une même fiche peut apparaître dans plusieurs paires.
- **134 groupes** : 134 ensembles obtenus en réunissant les paires qui partagent une fiche, même indirectement. Si l’audit signale A–B et B–C, A, B et C forment un seul groupe, même si A–C n’est pas signalée.
- **294 fiches distinctes** : 294 identifiants de fiches différents apparaissent dans ces 181 paires. Chaque fiche est comptée une seule fois, même si elle apparaît dans plusieurs paires. Cela ne veut pas dire 294 ouvrages différents ni 294 doublons.

**Exemple dans l’audit :** pour *Géométrie*, tome 2, de Marcel Berger, l’audit signale les paires 509–1129, 509–2584 et 1129–2584. Cela donne **3 paires, 1 groupe et 3 fiches distinctes**, sans prouver que les trois fiches décrivent la même édition.

Les 181 paires ne sont pas 181 fusions à faire : un groupe peut contenir plusieurs éditions, tomes ou formats. Aucune fusion n’a été exécutée pour ce bilan. Prochaine vérification : *Histoire de l’analyse* de Pierre Dugac, en préservant les liens et l’exemplaire de l’ouvrage de Dumas.

## Reproduction
Sur le cluster PostgreSQL 17 de test, définir `PG17_BIN` et `REHEARSAL_CLUSTER` d'après l'environnement local.

```bash
bash scripts/bash/audit_remaining_duplicates.sh "$PG17_BIN" "$REHEARSAL_CLUSTER" inventory > /tmp/remaining-dedup-current.txt
bash scripts/bash/audit_remaining_duplicates.sh "$PG17_BIN" "$REHEARSAL_CLUSTER" inspect > /tmp/remaining-dedup-isbn.txt
python3 scripts/python/summarize_duplicate_inventory.py /tmp/remaining-dedup-current.txt /tmp/remaining-dedup-isbn.txt
```

Résultat vérifié : `candidate_pairs=181 candidate_groups=134 distinct_records=294 equivalent_isbn_pairs=0`.

## Reprise après Tauvel (`3f5d8c3`)

La copie PostgreSQL 17 a été reconstruite depuis l’archive vérifiée à 2 496 fiches en rejouant les scripts publiés 19 à 113. Les contrôles Tauvel et la validation globale passent : **2 399 fiches**, 3 082 lignes d’import, 3 211 liens de citation, 564 lignes d’inventaire et zéro dépendance. Par rapport à l’archive de départ, 97 fiches ont été retirées. Cette reprise ne réalise aucune nouvelle fusion.

Le recomptage donne **133 paires candidates**, **100 groupes** et **219 fiches distinctes**. Aucune paire à ISBN équivalents. Ces chiffres remplacent le précédent instantané mais ne sont pas un nombre de fusions confirmées.

Les étapes sont reproductibles avec `scripts/bash/rebuild_dedup_checkpoint.sh` (binaires PostgreSQL 17, archive vérifiée de 2 496 fiches, nouveau chemin de cluster), puis `scripts/bash/audit_tauvel_checkpoint.sh` (binaires, cluster reconstruit, dossier de sortie).

## Après le fac-similé Lebossé–Hémery (étape 120)

Le catalogue de test compte **2 392 fiches**, soit 104 de moins que l’archive de référence. Les 3 082 imports, 3 211 liens de citation et 564 lignes d’inventaire sont inchangés.

Audit : `candidate_pairs=126 candidate_groups=93 distinct_records=205 equivalent_isbn_pairs=0`. Les paires candidates ne sont pas des doublons confirmés.

## Bilan après les vérifications Caldero–Germoni

Le catalogue de test contient **2 373 fiches**, soit 123 de moins que les 2 496 fiches de l’archive de départ. Le dernier audit conserve **113 paires candidates**, **84 groupes** et **185 fiches distinctes**, sans paire à ISBN équivalent. Les chiffres comptent les rapprochements du détecteur, pas des doublons confirmés. Le dernier lot a retiré cinq fiches qui n’y figuraient pas.

Les dernières preuves et les contrôles sont dans les [rapports sur Encores](../../logs/129_caldero_tome2_merge_test.md) et [sur les deux autres tomes](../../logs/130_caldero_series_merge_test.md). Les exemplaires déclarés pour *Encores* sont conservés sur leurs deux lignes tant que leur recoupement n’est pas confirmé. Pour les autres réserves, reprendre en priorité les cas où une page de titre, un ISBN, une pagination ou un inventaire permet d’attribuer l’édition ou le support à la citation. Aucune fusion n’est déduite des seules ressemblances de titre.
