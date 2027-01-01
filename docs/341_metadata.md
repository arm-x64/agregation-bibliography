# Checkpoint 341 — ISBN, années et mentions d’édition vérifiés

Base : catalogue 340, source `048ec5b0fa9c75b1beaa816aa3d45b5afb1a60bc`, manifeste `1ae12784`, archive SHA-256 `fb1b4c666b414610f5283623d656a15bcc2539ec9cbfabc33d22023a93864d75`. Le jury et la malle constituent des indications de l'ouvrage imprimé, non des preuves du tirage individuel. Les 2 320 notices, 3 221 citations, stocks, contributeurs, domaines et 107 dépendances restent intacts. Pas de rapprochement, suppression ni modification d'une valeur existante.

## Décisions

Le [CSV de revue](../data/review/editions-341.csv) conserve valeurs anciennes et nouvelles, toutes les lignes originales liées et les preuves publiques. Les colonnes `proposed_*` répètent l’ancienne valeur pour les champs non modifiés, y compris NULL. Le générateur vérifie le SHA-256 de la projection 340 et le registre préalable de tous les ISBN-10/13 normalisés. SHA-256 canonique du lot : `18fb79794f3cc00e04b26a3873fa5ff295d37f0a6ddbd43625dd9c0215442da1`.

| Notice | Champ complété | Valeur |
|---:|---|---|
| 498 | ISBN papier | 9782100044320 |
| 502 | ISBN papier | 9782100513796 |
| 524 | ISBN papier | 9782840741121 |
| 2561 | ISBN papier | 9782130392644 |
| 2564 | ISBN papier | 9782225826320 |
| 2766 | ISBN papier | 9782225821042 |
| 951 | année | 2008 |
| 1045 | année | 1999 |
| 1712 | année numérique | 2020 |
| 537 | édition | 1re édition |
| 622 | édition | 1re édition |
| 624 | édition | 1re édition |
| 895 | édition | 2e édition |
| 912 | édition | 1st edition |
| 2037 | édition | 1re édition |

Le lot papier attribue les identifiants aux notices de la bibliothèque de l'agrégation (inventaires physiques 2026 ou Rennes 2007). Les références de recommandations potentiellement proches conservent leurs identifiants propres, souvent NULL. Les tomes I/II d'Aubin restent distincts. Autebert 1992 est corroboré par deux bibliothèques et Lalement 1990 par Saïda, Mollat/Electre et l'inventaire INRAE; le catalogue CEA n'a pas pu être lu intégralement ici et n'est pas invoqué comme preuve de l'ISBN.

Les dates de Willem et Dumas sont bibliographiques : Willem est attesté par dépôt légal BnF 2008 et le nouveau flux ONIX du distributeur indiquant séparément la première publication et la date du format exact, 1er avril 2008. Une notice Relizane indique 2007, sans précision de tirage; elle n'est pas transcrite comme la date de l'exemplaire jury. Pour Dumas, l'éditeur et la recension Publimath 1999 sont corroborés par la nouvelle notice ENP qui identifie précisément ISBN et deux exemplaires papier de 1999, contre la date 2000 d'un vendeur isolé. Pour Thomas, deux catalogues de distribution d'eBooks attestent l'ISBN numérique exact et 2020 (eKnos précise 25 février), l'éditeur distingue les ISBN des supports. Aucun report automatique de date du format papier.

Les mentions de première édition reposent sur une mention positive et explicite : EPFL (622/624), ENP et Springer établissant le lien entre première édition Brémaud 1984 et deuxième édition remaniée 2009, Springer pour les actes SISDEP 93 et la notice de Mila pour Hiriart-Urruty 2009 (édition 1). Le catalogue EDP du dernier ouvrage affiche aussi édition 1 et ISBN identique mais date commerciale 2023; conserver 2009 et ne pas assimiler à une réimpression particulière. Cassini indique explicitement 2e édition pour Sa Earp–Toubiana, confirmée par des catalogues institutionnels. Le même ISBN figure chez un vendeur daté 2005, contre 2009 chez Cassini, BnF et les institutions : on conserve la réserve sur l'année. Le catalogue Springer 2007 archivé chez ABE confirme explicitement le même ISBN et « 1ère éd. 1984. Réimpr. corr. 1988. Réimpr. 1997 » : https://www.abe.pl/html/files/mathematics07.pdf#page=42 (537, pas de choix de tirage).

| Valeurs NULL | Avant | Après |
|---|---:|---:|
| ISBN | 1 723 | 1 717 |
| Année | 1 331 | 1 328 |
| Édition | 1 966 | 1 960 |
| Domaine | 64 | 64 |

## Réserves

- 1481 Audin 2006 : EDP indique « 1re édition » pour l'ISBN exact, mais l'avant-propos de l'auteure établit une première version en 1998 et explique les remaniements; ne pas transformer une numérotation commerciale spécifique à un éditeur en numéro de l'œuvre sans préciser davantage. [Éditeur](https://laboutique.edpsciences.fr/produit/166/9782759801800/geometrie), [avant-propos universitaire](https://irma.math.unistra.fr/~lfu/Teaching/GeometrieL3/Audin-Geometrie.pdf#page=10).
- 623 Douchet : éditeur [volume 1](https://www.epflpress.org/produit/346/9782880748920/analyse-volume-1) mentionne à la fois 3e édition dans le descriptif et 2e dans les caractéristiques; la fiche locale n'a ni date ni ISBN, contrairement au volume 2. Aucune extrapolation.
- 729 Isaac : la décision historique garde 2005/2006 sans précision de tirage; 554 Carrieu : 2007 (dépôt légal) vs parution 2008; les dates de cette manifestation n'ont pas été résolues dans ce lot. Les dates 845/846 Pólya–Szegő sont liées à plusieurs réimpressions; on ne transforme pas le numéro de la première édition anglophone en date de la réimpression. 490 Basili–Peskine : 1995/1997/1999 selon catalogues, aucun choix. 1643 Ciarlet : « nouvelle présentation » 2006 selon bibliothèque et « 5e édition » 2007 chez des vendeurs, pas d'ordinal ajouté. 761/762 Lax : mention d'ordinal trouvée chez vendeurs, pas corroborée par une mention explicite de l'éditeur Wiley et une notice institutionnelle exacte. Les autres candidats sans preuve correspondant exactement à leur ISBN ou manifestation ne sont pas enrichis sur la base de l'absence d'une autre édition.

## Reproduction et contrôle

```sh
python scripts/review/metadata_341.py catalogue340.json data/review/editions-341.csv
bash scripts/bash/restore_341_metadata_test.sh /chemin/vers/pg17/bin /chemin/vers/cluster-neuf
```

La projection source doit être celle du checkpoint 340, SHA-256 `5bb40ba9b4623329cfcd48c8b55936951293403d418c8fb34c4e9216f09fb368`. SQL : [prévisualisation annulée](../sql/data/341_metadata_preview.sql), [application](../sql/data/341_metadata.sql), [annulation](../sql/data/341_metadata_undo.sql). Les gardes imposent chaque valeur de départ, chaque champ final, le lot signé par SHA-256, l’absence de collision pour les nouveaux ISBN et le nombre exact de modifications. Les tests comparent les valeurs de toutes les autres notices et les 21 empreintes protégées; le graphe (107 arêtes, 267 couples accessibles, profondeur 6, aucun cycle) reste inchangé. L’annulation doit restaurer les 23 empreintes; la réapplication doit reproduire les mêmes octets. Les cinq refus prévus couvrent identité altérée, collision ISBN-10/13, annulation prématurée, réapplication et modification externe d’une mention d'édition. Voir [journal d’exécution](../logs/metadata/341_metadata_execution.md) pour les résultats effectivement observés. Aucun accès à une base de production.
