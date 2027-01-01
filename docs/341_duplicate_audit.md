# Checkpoint 341 — revue non destructive des rapprochements

Base : projection publique 340, SHA-256 `5bb40ba9b4623329cfcd48c8b55936951293403d418c8fb34c4e9216f09fb368` (2 320 notices, 3 221 liens sources, 107 dépendances). Aucun regroupement ou transfert d'identifiant n'est exécuté par cette revue.

## Périmètre et résultats

Le [rapport complet](../data/review/duplicates-341.csv) rapproche les titres et les chaînes de crédits strictement égaux après normalisation Unicode (accents, espaces, ponctuation, casse) ainsi que les ISBN-10 et ISBN-13 équivalents. Les neuf décisions explicites de maintien séparé du [registre historique](../data/review/duplicate_edition_holds.md) sont également conservées, même lorsqu'elles ne satisfont pas la clé. Cette sélection est différente de l'audit final de l'étape 213 : elle est plus large sur les champs non précisés; une paire candidate n'est pas un doublon confirmé. L'ordre des auteurs n'est pas modifié; les variantes de titre et de crédit peuvent donc échapper au filtre.

| Résultat | Paires |
|---|---:|
| Total | 679 |
| Champs explicitement distincts (année, édition ou tome) | 307 |
| ISBN différents | 1 |
| Maintiens séparés historiques | 9 |
| À expertiser, sans fusion | 362 |

299 groupes de titre et crédits normalisés répétés; **aucun groupe à ISBN-10/13 équivalent**. Les divergences de champ sont des motifs de revue, pas une preuve d'identités différentes. Parmi les 362 paires compatibles, le [rapport prioritaire](../data/review/duplicates-341-priority.csv) retient 37 paires avec année non vide et égale, éditeur normalisé non vide et égal, volume normalisé égal, dont 25 où une seule notice porte un ISBN. Ces 37 cas constituent une file de revue, pas une autorisation de fusion. Vérifier les supports, les citations originales et les éditions avant toute décision, en particulier les documents numériques distincts.

## Exemples de vérification

- **23/502/2227, Bercu–Chafaï** : [Dunod](https://www.dunod.com/sciences-techniques/modelisation-stochastique-et-simulation-cours-et-applications) et [2iE](https://documentation.2ie-edu.org/cdi2ie/opac_css/index.php?id=79&lvl=coll_see) attestent l'imprimé 2007, ISBN 9782100513796; 502 a une déclaration d'un exemplaire au jury externe 2026, 23 et 2227 des recommandations sans preuve du support. Aucun transfert, aucun regroupement.
- **524/1825, Boissonnat–Yvinec** : [Mostaganem](https://catalogue.univ-mosta.dz/bc/index.php?id=548&lvl=coll_see) et [Oran](https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=735&lvl=coll_see) confirment l'imprimé original 1995, 9782840741121, et non l'ISBN 9782840741145 du livre Cousineau–Mauny. 524 a une déclaration d'un exemplaire, 1825 reste une bibliographie de recommandation.
- **498/2573, Benidir–Barret** : [Chlef](https://bu.univ-chlef.dz/index.php?id=56122&lvl=author_see) et [Annaba](https://biblio.univ-annaba.dz/ingeniorat/wp-content/uploads/2021/03/Catalogue-analytique-621.381-pdf.pdf#page=22) corroborent les mêmes ISBN-13/10 (9782100044320 / 210004432X) et année 1999. La notice 498 du jury externe 2026 a une déclaration d'un exemplaire. L'autre reste séparée.
- **2561/2562/484, Aubin** : [ENSMA](https://bibliotheque.ensma.fr/index.php?id=10763&lvl=author_see) et [Mostaganem](https://catalogue.univ-mosta.dz/bc/index.php?id=176&lvl=publisher_see) distinguent les deux tomes de 1987, 9782130392644 (I) et 9782130392651 (II); le deuxième ISBN reste sur 484, sans copie vers 2562.
- **184/2564 et 224/1850/2766** : bibliothèques physiques de Rennes distinctes des listes de recommandations; édition originale attestée selon les revues 084 et 086. Le CSV de métadonnées expose toute décision retenue.
- **2619, Chatelin** : [Oran](https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=2065&lvl=notice_display) et [CNRS](https://catalogue.cefe.cnrs.fr/index.php?id=1307&l_typdoc=&lvl=publisher_see&nb_per_page_custom=25&nbr_lignes=206&page=2) distinguent deux ISBN pour le titre de 1988, sans preuve suffisante du support de l'exemplaire cité. Maintien NULL.
- **2885, Sedgewick** : [Chlef](https://bu.univ-chlef.dz/index.php?dcote=0&id=32&lcote=3&location=18&lvl=section_see&main=0&nb_per_page_custom=50&nbr_lignes=558&nc=0&page=1&plettreaut=&ssub=) mentionne expressément une republication en 2007 avec nouvel EAN; ne pas attribuer arbitrairement ce dernier à l'édition de 2004.
- **121/2838, Norris** et **131/848, Prasolov** : plusieurs manifestations; conserver les ISBN NULL sans nouvelle preuve du support. Les maintiens papier/numérique du registre n'ont pas été réouverts.
- **1091/1686/1715** : deux ISBN distincts sur les notices déjà renseignées; ne rien attribuer à la troisième sans preuve de manifestation.

## Reproduction

```sh
python3 -B scripts/review/341_duplicate_audit.py catalogue340.json data/review/duplicates-341.csv
python3 -B scripts/review/341_duplicate_priority.py data/review/duplicates-341.csv data/review/duplicates-341-priority.csv
```

Le premier script vérifie la projection et ses effectifs avant revue; le second établit la priorité sans modifier les lignes sources. Journaux distincts dans `logs/metadata/341_execution.md`. Aucun SQL de fusion, aucune modification de stock, aucune réattribution de citation.
