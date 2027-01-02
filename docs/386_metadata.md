# 386 — première reprise des années et libellés d'édition

Base de données : **checkpoint 384**, 2 320 notices, 3 221 citations, 107 dépendances (267 couples accessibles). Le commit documentaire 385 clôturait l'ancienne recherche ISBN, sans nouveau dump. La nouvelle demande reprend années et éditions, sans changement des ISBN pour ce lot.

## Périmètre et preuves

Le script `scripts/review/screen_386_dates.py` a identifié 582 notices avec ISBN déjà renseigné et au moins un champ manquant : 388 édition seule, 5 année seule, 189 les deux. Il recoupe les preuves des migrations 338–384 (197 lignes de candidats historiques, voir `logs/metadata/386_date_screen.txt`). La première passe réutilise les manifestations déjà établies à l'époque par les éditeurs, les notices nationales, et les catalogues institutionnels : elle ne refait pas arbitrairement l'attribution ISBN. Les preuves exactes et les citations originales sont conservées dans chaque décision du CSV. Le générateur vérifie le SHA-256 de la projection publique 384. Les sources historiques ont été réexaminées dans les dossiers de preuve existants; aucun nouvel accès distant n'a été nécessaire pour ce lot.

Les années sont des dates de publication bibliographique de la manifestation identifiée, non des dates d'impression individuelle. Les libellés d'édition ne sont renseignés que lorsqu'une édition est explicitement documentée (par exemple 1162, seconde édition entièrement révisée, Lyon PDF original et Sudoc; 188, deuxième édition 2014, bibliographie intégrale et Sudoc; 2199 et 2203, ordinals annoncés par Cassini et confirmés par Sudoc/BnF; 1700 et 1708, édition numérique confirmée par le catalogue ScholarVox/NEOMA et le format éditeur). Les termes « nouvelle édition » et « édition revue » sont conservés sans leur inventer de numéro. Une réimpression identifiée ne suffit pas à déduire une date individuelle. La première édition n'est pas déduite simplement de l'absence de concurrent.

Les 19 années conflictuelles ou insuffisamment étayées restent NULL, avec motifs spécifiques dans la file (par exemple 133, 2000 et 2001 sous le même ISBN; 1149, 1977 et 1997; 1891, copyright 2015 et dates de catalogue 2016; 2179, 2001/2002; 2568, 1999/2000; 3167, 1996/1997). Aucun champ renseigné n'est corrigé. Les autres champs restent à examiner ultérieurement et leur statut ne signifie pas que des sources externes sont épuisées.

## Résultat

| Champ | Avant | Ajout | Après |
|---|---:|---:|---:|
| ISBN renseignés | 795 | 0 | 795 |
| Années renseignées | 992 | 90 | 1 082 |
| Éditions renseignées | 360 | 25 | 385 |

103 notices modifiées (12 avec les deux champs). 115 valeurs ajoutées. CSV complet `data/review/editions-386.csv`, empreinte canonique `aca5b815239e2a7dc71abeb982fce0f6fdaac5315d0c684592ef5a7ad1c3278c`. La file durable `data/review/date-edition-queue-386.csv` recense les 3 288 champs NULL initiaux (une ligne par champ; 115 AJOUT_386, 19 HOLD_DATE et 3 154 A_REVOIR). Elle rappelle le statut et motif antérieur de la file ISBN pour les notices concernées, sans modifier la file ISBN 384. Les futurs lots pourront réexaminer les ISBN si et seulement si une nouvelle preuve de manifestation le justifie.

## Validation

Le script `scripts/bash/restore_386_metadata_test.sh` a restauré l'archive 384 sous PostgreSQL 17.12 dans un cluster isolé, contrôlé l'empreinte initiale, comparé aperçu/application, puis refusé les mutations d'identité, d'éditeur, d'ISBN, l'annulation prématurée, la deuxième application et la valeur d'année modifiée. Les 103 lignes correspondent exactement, tous les champs non modifiés (ISBN compris) et 21 empreintes protégées concordent, les 23 empreintes sont identiques après annulation, et la réapplication reproduit l'état après migration. Graphe et intégrité validés. Journal : `logs/metadata/386_metadata_execution.md`. Aucune archive, branche distante, application publique ni donnée personnelle n'a été modifiée par ce travail isolé; la publication et la vérification des sites relèvent de l'intégration.
