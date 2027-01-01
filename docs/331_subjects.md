# 331 · Deuxième lot de classement des domaines

Le [dump 331](../dump/agregation-enriched-2320-331.dump) contient déjà ce lot ; ne pas le réappliquer.
Le [CSV des décisions](../data/review/domaines-331.csv) complète 70 domaines auparavant NULL, conformément à la [nomenclature 328](328_subjects.md). Aucun livre ajouté, supprimé ou fusionné.

## Périmètre et preuve

Les titres et, pour les séries, les volumes explicites de la restauration 330 constituent la preuve du classement. Les 70 notices ont des auteurs, un ISBN enregistré et au moins un lien de provenance dans le catalogue. Le CSV reprend exactement les titres, volumes, auteurs, éditeurs, années, éditions et ISBN existants ; les valeurs absentes restent NULL. Le contrôle SQL refuse toute divergence d'identité ou disparition de provenance. Il ne s'agit pas d'une nouvelle vérification indépendante des ISBN, des tirages ou des éditions : aucun de ces champs n'est modifié. Les ouvrages ambigus, les titres généraux et les rapprochements approximatifs sont laissés à une revue ultérieure.

Les intitulés bilingues rejoignent les mêmes domaines français (p. ex. « Functional Analysis » → « Analyse fonctionnelle »). Pour Andler/Bloch/Mailliard et Flory, le tome explicite prévaut sur le titre générique de la série. Les ouvrages dont les deux axes sont explicites reçoivent deux libellés séparés par un point-virgule ; on ne déduit pas de prérequis. Les deux notices Garet/Kurtzmann de même titre ont chacune une décision de domaine, sans arbitrer les ISBN ou fusionner les éditions.

| Domaine | Notices |
|---|---:|
| Algèbre linéaire | 12 |
| Algèbre linéaire; géométrie | 3 |
| Analyse complexe | 4 |
| Analyse fonctionnelle | 12 |
| Analyse numérique | 4 |
| Analyse numérique; optimisation | 1 |
| Analyse numérique; équations différentielles | 1 |
| Géométrie différentielle | 3 |
| Mesure et intégration | 1 |
| Mesure et intégration; probabilités | 2 |
| Probabilités | 15 |
| Probabilités; statistique mathématique | 6 |
| Théorie des nombres | 2 |
| Topologie | 2 |
| Topologie; analyse fonctionnelle | 2 |
| **Total** | **70** |

| Indicateur | 330 | 331 |
|---|---:|---:|
| Notices | 2 320 | 2 320 |
| Domaine renseigné | 678 | 748 |
| Domaine NULL | 1 642 | 1 572 |
| Liens aux sources | 3 221 | 3 221 |
| Dépendances directes | 38 | 38 |
| Couples accessibles | 90 | 90 |
| Cycles | 0 | 0 |

## Exécution et vérification

Utiliser PostgreSQL 17 depuis la racine sur une restauration isolée du [330](../dump/agregation-enriched-2320-330.dump). L'aperçu annule sa transaction ; l'application et l'inverse sont atomiques. L'inverse vérifie les valeurs attendues et ne remet à NULL que les 70 sujets. Un conflit annule le lot entier.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_330 -f sql/data/331_subjects_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_330 -f sql/data/331_subjects.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_330 -f scripts/tests/331_subjects.sql
# Pour revenir au 330 :
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_330 -f sql/data/331_subjects_undo.sql
```

Le [pilote de restauration](../scripts/bash/restore_331_test.sh) a exécuté les contrôles sur PostgreSQL 17.12 : comparaison des 23 empreintes de base, aperçu sans écriture durable, 70 lignes exactes, 21 empreintes préservées, comparaison de tous les autres champs des 2 320 notices, invariants d'inventaire et de source, graphe sans cycle, quatre refus de changements conflictuels, annulation et rejeu. Le nouvel export a été restauré dans une seconde base et les 23 empreintes comparées ; son annulation reproduit intégralement le 330. Voir le [journal](../logs/metadata/331_execution.md) et les [empreintes](../dump/agregation-enriched-2320-331.fingerprints.txt).

Pour recréer le CSV de revue à partir du dump 330, le script [prepare_331_review.sh](../scripts/bash/prepare_331_review.sh) extrait les candidats dans une nouvelle zone isolée ; [subjects_331.py](../scripts/review/subjects_331.py) reproduit les décisions explicites à partir de ce CSV, sans heuristique de classement automatique.
