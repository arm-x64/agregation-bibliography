# 387 — années et mentions d’édition nationales

Base checkpoint 386 (main `805055ec4264ed966af65933872d239c6f9c3e77`), projection publique vérifiée SHA-256 `4a2400870dc91e40fe57981e71bb58a5eddb72cebdb1f18855169332def5c672`. Aucun changement d’ISBN dans ce lot.

## Recherche

Le script `scripts/review/screen_387_legacy.py` a ciblé 385 notices avec ISBN déjà renseigné, champ encore A_REVOIR et sans preuve historique issue des migrations récentes : 383 éditions et 49 années manquantes (certaines notices cumulées). 254 lignes de revues 001–103 ont été extraites. Nombreuses preuves anciennes indiquent explicitement l’absence de mention ou une opposition entre deux dates : on ne réutilise pas la seule existence d’un ISBN comme preuve d’une édition numérotée.

La nouvelle recherche par identifiant exact a interrogé 85 ISBN Sudoc (UNIMARC, champs 010,073,183,200,205,214/210,305,452,700/701) et neuf notices d’éditeur Springer, conservant les résultats textuels et erreurs HTTP dans `logs/metadata/387_sudoc_authority.txt` et `logs/metadata/387_springer_authority.txt`. Quatre erreurs HTTP Sudoc (404 et 503), deux 404 sur les notices Springer, sans contournement. Il ne s'agit pas d'une recherche exhaustive des 385 cibles.

Les décisions sont explicites dans `data/review/date-edition-decisions-387.csv`. Les éditions acceptées sont attestées par la mention de l’éditeur pour le même ISBN imprimé, ou une notice nationale de titre, auteurs, volume et identifiant correspondants avec champ 205. Les mentions entre crochets fournies par le catalogueur ne sont pas assimilées à un numéro imprimé sans corroboration : 817 a aussi la première édition DL1995 explicitement distinguée; 818 reçoit seulement « Nouvelle édition », attesté par deux notices, sans déduire le numéro. Pour 908, le champ 305 confirme explicitement que l'auteur a refondu et mis à jour l'édition de 1967 en 1992. Les tirages et fac-similés ne sont pas transformés en éditions ordinales.

La seule année ajoutée est 1981 (791, Masson, Malliavin–Warusfel, exercices). Deux notices nationales de 1981 portent l'ancien ISBN10 malformé; le catalogue universitaire Guelma confirme le titre, auteurs, ISBN13 valide déjà attribué et l'année 1981. Date bibliographique, pas date de tirage de l'exemplaire. Le millésime divergent d'un agrégateur marchand d'un autre éditeur ne fonde pas un changement de la manifestation Masson.

Les années divergentes restent inchangées (510, 458 notamment), comme les dates existantes. 453 : le Sudoc signale que « seconde édition » est une erreur; 922 et 1035 : plusieurs éditions partagent le même ISBN; 1062 : publication corrigée 2019 avec le même ISBN de la première édition, d'où réserve; 845/846 : le simple « edition number 1 » actuel de Springer ne suffit pas à identifier l'édition du texte réimprimé. Les anciennes réserves sont conservées.

## Résultat

| Champ | Avant | Ajout | Après |
|---|---:|---:|---:|
| ISBN renseignés | 795 | 0 | 795 |
| Années renseignées | 1 082 | 1 | 1 083 |
| Éditions renseignées | 385 | 14 | 399 |

15 notices changées, 15 valeurs complétées. CSV `data/review/editions-387.csv`, empreinte canonique `deba04c6160b42b36cd40a4f6f17f521a5ccdc6bdd5728492630f95e9c714788`.

La file `data/review/date-edition-queue-387.csv` conserve les 3 288 clés (notice,champ), dont 115 AJOUT_386 préservées, 15 AJOUT_387, 23 HOLD_DATE (19 anciennes et 4 nouvelles), 13 HOLD_EDITION et 3 122 A_REVOIR. Les anciennes preuves ISBN et raisons restent présentes. Les résultats négatifs de recherche sans conflit concret restent à revoir par d'autres autorités dans des lots ultérieurs; ils figurent dans les journaux d'interrogation pour éviter de répéter aveuglément les mêmes requêtes.

## Test

`scripts/bash/restore_387_metadata_test.sh` restaure l'archive publiée 386 dans un cluster PostgreSQL 17.12 isolé. Validation : aperçu, application, six refus (identité, éditeur, ISBN existant modifié, annulation prématurée, réapplication et valeur modifiée), annulation, réapplication déterministe. Toutes les valeurs non touchées, 21 empreintes protégées, les 23 empreintes après annulation, les 2 320 notices, 3 221 citations, 64 sujets NULL et le graphe (107 liens, 267 couples accessibles) sont vérifiés. Journal `logs/metadata/387_metadata_execution.md`. Aucune écriture distante ou base publique, aucune archive supplémentaire générée par l'agent; intégration et vérification de l'entrée utilisateur par le parent.
