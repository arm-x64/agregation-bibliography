# 326 · Six éditions issues de la revue 325

La migration porte le catalogue de **2 310 à 2 316 notices**. Le [CSV du 30 décembre](../data/review/ouvrages-candidats-325.csv) et le [dossier de recherche](325_candidates.md) restent intacts. Le [dump publié](../README.md) contient déjà cette migration.

## Éditions vérifiées le 30 décembre 2026

La confiance forte porte sur l’œuvre. Le diagramme ne précise aucune édition. Les six choix ci-dessous reprennent les imprimés documentés par le CSV.

| Repère | Notice | Ouvrage et crédits | Édition retenue | ISBN-13 et contrôle |
| --- | ---: | --- | --- | --- |
| Z51 | 3205 | *Introduction to Linear Algebra*, Gilbert Strang | Wellesley-Cambridge Press, 5e, 2016 | [9780980232776 · BnF](https://catalogue.bnf.fr/ark:/12148/cb45107050k) |
| Z52 | 3206 | *Linear Algebra and Its Applications*, David C. Lay, Steven R. Lay et Judi J. McDonald | Pearson, 5e, 2016 | [9780321982384 · CiNii](https://cir.nii.ac.jp/crid/1970586434832872373) |
| Z55 | 3207 | *Elementary Differential Equations and Boundary Value Problems*, William E. Boyce et Richard C. DiPrima | Wiley, 10e, © 2012 | [9780470458310 · CiNii](https://ci.nii.ac.jp/ncid/BB14766542) |
| Z57 | 3208 | *Fundamentals of Differential Equations*, R. Kent Nagle, Edward B. Saff et Arthur David Snider | Pearson, 9e, 2017, © 2018 | [9780321977069 · Pearson](https://www.pearson.com/en-us/subject-catalog/p/fundamentals-of-differential-equations/P200000006302/9780321977069) |
| L2 | 3209 | *Partial Differential Equations for Scientists and Engineers*, Stanley J. Farlow | Dover, 1993, réédition de Wiley 1982 | [9780486676203 · Miami University](https://campusstore.miamioh.edu/partial-differential-equations-scientists/bk/9780486676203) |
| L3 | 3210 | *Partial Differential Equations: An Introduction*, Walter A. Strauss | Wiley, 2e, janvier 2008 | [9780470054567 · Wiley](https://www.wiley.com/en-ie/partial-differential-equations-an-introduction-2nd-edition-p-9780470054567) |

Pour Z52, le guide étudiant porte un autre ISBN. Pour Z57, Pearson indique le 9 janvier 2017 et donne l’ordre des trois auteurs. Pour L3, Aaron Strauss (auteur 914, notice 788) garde son identité et ses liens. Le rapprochement des ISBN et des crédits sur la restauration 325 est consigné dans le [journal](../logs/metadata/326_execution.md).

**Quatre fiches restent en revue.** Z50 et L4 sont probables, les versions ou les titres restent à préciser. Z58 et L6 demandent confirmation des crédits ou du titre. Aucune des quatre ne crée de notice, de crédit ou de ligne d’import.

## Provenance et protection des données

Le script lit le CSV avec `psql` depuis la racine du dépôt. Il vérifie son SHA-256 et la liste des six repères. Le lot conserve le nom et l’empreinte du fichier complet. Ses six lignes conservent chacune les 30 champs bruts, dont les adresses des sources, les réserves et les identifiants Draw.io. La numérotation commence à 1 après l’en-tête et conserve les positions 2, 3, 4, 5, 7 et 8. Chaque ligne est reliée à sa notice par `book_source`.

| Données | 325 | 326 |
| --- | ---: | ---: |
| Notices | 2 310 | 2 316 |
| Auteurs | 1 203 | 1 214 |
| Crédits ordonnés | 3 865 | 3 876 |
| Lots | 43 | 44 |
| Lignes brutes | 3 082 | 3 088 |
| Liens aux sources | 3 211 | 3 217 |

Les 564 disponibilités, les 1 236 exemplaires et les 24 dépendances restent inchangés. Sans indication de stock, la vue existante classe les six ajouts dans `MUST_BUY`. Aucune relation pédagogique ne se déduit de cette sélection.

## Reproduire sur PostgreSQL 17

Depuis la racine du dépôt, utiliser Bash, Python 3, les utilitaires GNU dont `sha256sum` et les binaires PostgreSQL 17. Le pilote crée un cluster local isolé sur le port 55446. Choisir un répertoire inexistant. Il conserve les rapports et le cluster arrêté.

```bash
bash scripts/bash/restore_326_test.sh /usr/lib/postgresql/17/bin ../test326
```

Le [pilote](../scripts/bash/restore_326_test.sh) vérifie le dump 325 et ses 23 empreintes avant les essais. Il compare l’aperçu à l’application, les anciennes lignes aux originaux et les champs importés au CSV. Il rejoue les contrôles du graphe, les refus et l’annulation, y compris après un ajout indépendant. Les horodatages du lot reflètent l’exécution réelle.

## Utiliser la migration séparément

Sur une [restauration 325 vérifiée](catalogue_guide.md#rebuild-step-325-from-step-324), avec le rôle propriétaire des tables et des séquences, exécuter depuis la racine du dépôt. Garder le fichier CSV dans sa forme publiée, avec BOM et fins de ligne CRLF. L’aperçu annule sa transaction, y compris les allocations d’identifiants.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_325 -f sql/data/326_candidates_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_325 -f sql/data/326_candidates.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_325 -f sql/10_validate_database.sql
```

Une deuxième application est refusée. Pour revenir au 325, annuler d’abord les changements ultérieurs qui référencent les six notices ou leurs auteurs. L’annulation refuse un lot incomplet, corrigé ou lié à de nouvelles données. Elle laisse les séquences avancées si des identifiants ultérieurs ont été alloués. Sur une restauration propre, les 23 empreintes initiales sont retrouvées.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_325 -f sql/data/326_candidates_undo.sql
```
