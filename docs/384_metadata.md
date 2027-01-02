# Revue 384 — sous-titres et qualificatifs dans les inventaires historiques originaux

Base publique 383, commit `ef8e3295a2a5c8428a6f95509f3c48b998e5afb1`, projection SHA-256 `0506b24fc4f41c715b39d0a48e448cd4079515e69355b32ca4a06e1a838327db`, file SHA-256 `71d8bc00a6063e47dcbe15bfdd83b998d4357e222a77282c400dc958a357a5f2`. 2 320 notices, 794 ISBN, 1 526 HOLD.

## A14 — inventaires physiques originaux

Après l'approche chronologique A12 et les nombres discriminants B13, relire les lignes d'origine au-delà du titre tronqué par le CSV. Le script `audit_384_holdings_rows.py` vérifie les empreintes, examine **les 1 526 HOLD/1 826 citations** et relie chaque notice à ses lignes de source historique parmi les cinq fichiers suivants. L'original de Rennes porte l'en-tête « rapport du jury — session 2007 » (capture 2010) ; Lyon l'en-tête « Malle de Paris 2010 ».

| Source | Notices et références HOLD |
|---|---:|
| Rennes A | 67 |
| Rennes D | 50 |
| Rennes H | 71 |
| Rennes N | 54 |
| Lyon 2010 | 120 |
| Total | 362 |

Le dépistage compare le titre et les auteurs aux **cellules HTML entières** ou aux lignes PDF/colonnes autour des cotes, préserve le contexte adjacent et les continuations. La table `logs/metadata/384_holdings_rows.tsv` contient l'ensemble des rapprochements candidats. **332 candidats fortement rapprochés, 9 ambigus, 21 faibles, 169 avec des mots supplémentaires et deux continuations détectées.** Ce n'est pas une validation automatique des 332 identités et les 169 mots supplémentaires incluent ponctuation, espaces OCR, autres volumes et quantités. Le script ne modifie aucun champ : seul l'examen manuel de la ligne exacte, du titre complet, de la date de collection et de l'autorité permet une attribution. Les faibles rapprochements sont notamment causés par les auteurs répétés/ellipses (Arnaudiès, Ramis), auteurs entre des lignes (Faraut, FGN, Trignan), erreurs OCR (SturMFELDS, WILLLEM), et groupes de volumes dans une seule cellule (Monier, Godement, Franchini/Jacquens, Gostiaux). Les contextes ne doivent pas être lus comme l'édition de chaque volume ni comme une preuve de cote distincte. Exécution initiale bloquée par module bs4 absent, remplacée par HTMLParser standard ; les exécutions et la correction du classement sont journalisées.

## Ajout 1162 — Pierre Brémaud

L'original Lyon, PDF page3 ligne8, cote 519.2 BRE, indique **« Initiation aux Probabilités et aux chaînes de Markov (2ème édition entièrement révisée) »**. Le CSV 25 et le titre normalisé ont omis ce qualificatif, expliquant l'ancienne réserve 351. Il s'agit d'une collection physique explicitement datée 2010.

- [Springer](https://link.springer.com/book/10.1007/978-3-540-68402-2) indique seule édition 2 brochée, 11 septembre 2009, ISBN 9783540314219, ebook 9783540684022 distinct. Une [annonce Springer contemporaine dans Gazette SMF 118 page90](https://smf.emath.fr/system/files/filepdf/gaz-118.pdf#page=90) donne exactement « Deuxième édition entièrement révisée » et cet ISBN.
- [Sudoc PPN136889530](https://www.sudoc.fr/136889530.xml), unique pour cet identifiant, confirme broché, carrier imprimé `nga`, ©2009, et zone 205 « 2e édition entièrement révisée ». Sa zone 305 indique que la première édition est parue en 1984 sous le titre distinct *Introduction aux probabilités. Modélisation des phénomènes aléatoires* (notice 537 déjà ISBN 9783540136125). La zone 452 relie explicitement l'autre manifestation numérique, non le tirage imprimé.
- [CiNii](https://ci.nii.ac.jp/ncid/BB04238049?l=en) confirme le même imprimé. Aucun autre ISBN de 2e édition physique antérieure ou compatible avec 2010 n'a été identifié. Aucun équivalent ISBN10/13 dans la projection ; seul le 1162 représente ce titre exact après ancien regroupement 276. Pas de transfert du 537, aucun changement de date/édition ou crédit protégé, aucune assertion de tirage individuel.

### Réserves conservées

- 1153 Benzoni : « 2 exemplaires » ne justifie pas une deuxième édition, `edition_label=2` protégé et contradictoire avec la première en 2010. 1301 Ramis L2 : original page16 700 exercices, manifestation concurrente 760 ; aucun rapprochement forcé. 1294 exact 3e édition imprimée dans Lyon mais citation CY contradictoire/sources fusionnées, préserver. 1166 Calais 3e, 1205 Duverney 2e, 1280/1281 Monier années et éditions, 1272 nouvelle édition, 1231 Gostiaux, 1325 Toulouse : codes déjà occupés ou anciennes réserves justifiées. 1176 Chow–Teicher deuxième édition et 1238 Grimmett–Stirzaker third edition ne distinguent pas reliures/variantes concurrentes de même édition, ne pas forcer. 1184 mention supplémentaire « 1 exemplaire IREM » est stock, non identifiant. 1212 Faraut, 1217/3018 FGN, 1295–1299 Ramis, 1326/1327 Trignan relus dans lignes adjacentes exactes : aucune mention d'édition supplémentaire ; ne pas prendre un titre voisin ou partager cotations pour conclure. 1267 Marco/Lazzarini plutôt que Thieullen/Weil dans l'original, déjà réserve de collision/édition.
- Rennes original : Andler et coll. plusieurs sous-titres partagent une cellule, Appel trois langues et plusieurs variantes, Habsieger/Martel plusieurs volumes sous titres/groupes, Leichtnam/Schauer plusieurs éditions, Lelong-Ferrand A-A' distinct de M-M' sans date/ordinal, Godement tomes 1/2/3 (codes déjà affectés), Monier tomes 1–4 et volumes d'algèbre groupés sans date/édition ; Mascart/Stoka tomes 2–4 sans ISBN individualisé. Ne pas traiter les mots d'un autre volume de la cellule comme un sous-titre nouveau. Les autres motifs individuels sont préservés dans la table.

## B14 — audit complémentaire hors inventaires

Résultat indépendant sans ISBN sûr : 32 sources archivées non-inventaires, 31 PDF textuels et une sans PDF, 984 HOLD liés, 1 183 références, 1 471 pages ; 368 indices textuels nouveaux apparents/121 IDs, 249 contextes groupés. Les dates, ordinals et volumes vrais restent collision/ambiguïté/conflit ou une ligne voisine. Aucun transfert, aucun ajout. Voir [le rapport indépendant de B14](384_wrapped_citations_audit.md).

## Migration

Canonical SHA-256 `203f4f62caa91291092de19d433645c2095c0c8ac0f36ab6d5579e8cb5fc385c`. Fichier `data/review/editions-384.csv`, uniquement 1162. File de 1 717 lignes : une transition HOLD→AJOUT, 1 716 autres lignes préservées. 795 ISBN / 1 525 HOLD après application ; 2 320 notices, 3 221 citations, 107 arêtes, 267 couples accessibles, zéro cycle ; 1 328 dates, 1 960 éditions et 64 sujets absents inchangés. SQL prévisualisation/application/annulation réversible, scripts `metadata_384.py`, `build_metadata_384.py`, `isbn_queue_384.py` et `check_isbn_384_queue.py`. PostgreSQL 17.12 restauré depuis 383 et testé par `restore_384_metadata_test.sh`  ; exit 0, six refus attendus, 21 empreintes protégées, 23 empreintes après annulation, réapplication vérifiée ; journal `logs/metadata/384_metadata_test.txt`. Aucun push, aucune modification de base distante. Les passes A14 positive et B14 négative ne constituent pas deux recherches sans résultat après le dernier ajout.
