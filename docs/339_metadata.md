# Checkpoint 339 — ISBN, sans modification du graphe

Revue ciblée des notices datées du catalogue 338. Treize identifiants ISBN-13 de manifestations éditoriales vérifiées sont ajoutés exclusivement à des champs ISBN jusque-là NULL. Aucun changement de date, de numéro d'édition, de titre, d'auteur, de domaine ou de graphe. Les identifiants d'édition sont distincts des ISBN des formats numériques ou des rééditions, et ne prétendent pas identifier le tirage matériel individuel d'un exemplaire.

## Décisions et preuves

Le fichier `data/review/editions-339.csv` conserve le titre, les auteurs, l'éditeur et les valeurs d'origine; les champs `proposed_*` reprennent les valeurs identiques ou la valeur à compléter. Il donne pour chacun les références de lignes des citations d'origine et les URL précises des témoins. Le script `scripts/review/339_original_citations.py` permet de vérifier en lecture seule les lignes originales.

| ID | Ouvrage, manifestation | ISBN |
|---:|---|---|
| 608 | Dembo et Zeitouni, Large Deviations Techniques and Applications, 2e, Springer 1998 | 9780387984063 |
| 843 | Pevzner, Computational Molecular Biology: An Algorithmic Approach, MIT Press 2000 | 9780262161978 |
| 850 | Preparata et Shamos, Computational Geometry, Springer 1985 | 9780387961316 |
| 932 | Truss, Foundations of Mathematical Analysis, Oxford 1997 | 9780198533757 |
| 1240 | Guerre-Delabrière, Suites, séries, intégrales, Ellipses 2009 | 9782729850548 |
| 1278 | Monier, Géométrie, cours et 400 exercices, Dunod 2e 2000 | 9782100049189 |
| 1282 | Monier, Algèbre MP, cours et 500 exercices, Dunod 4e 2004 | 9782100075669 |
| 1328 | Vidonne, Groupe circulaire, rotations et quaternions, Ellipses 2001 | 9782729808440 |
| 1817 | Wack et al., Informatique pour tous en CPGE, Eyrolles 2013 | 9782212137002 |
| 1940 | Franchini et Jacquens, L'oral en poche, Ellipses 2e 2025 | 9782340100497 |
| 2569 | Badouel et al., Problèmes d'informatique fondamentale, Springer 2001 | 9783540423416 |
| 2636 | Cousineau et Mauny, Approche fonctionnelle de la programmation, Ediscience 1995 | 9782840741145 |
| 2909 | Turing, La Machine de Turing (présentation Girard), Seuil 1995 | 9782020135719 |

Sélection prudente des manifestations :

- **608, 843, 850, 932** : citations physiques du rapport du jury 2026; année bibliographique déjà établie dans les revues antérieures 087, 098, 081 et 100. Cette revue vérifie les notices de catalogues physiques datées et, lorsque disponible, l'édition initiale selon l'éditeur qui distingue les rééditions souples/numériques. Pour 850, KIT identifie les deux ISBN régionaux dans la même notice d'édition 1985; l'ISBN papier canonique de l'éditeur est retenu. 932 : trois catalogues indépendants Harvard, KAIST et Bahir Dar s'accordent sur le même imprimé relié 1997. Les notices ne disent pas que le stock déclaré a précisément la même reliure ou date d'impression.
- **1240, 1278, 1282, 1328** : le [PDF d'origine de la malle de Lyon 2010](http://agregmaths.free.fr/doc/divers/malle%20lyon.pdf) donne des cotes physiques (respectivement 515.2 GUE, 516.07 MON, 512.07 MON et 510.7 VID). Pour Monier, le document indique explicitement 2000 et 4e édition 2004. Les catalogues imprimés confirment les ISBN; l'impression 2005 différente de 1282 n'est pas assimilée.
- **1817** : référence source Wack dans la bibliographie Naereen, p.10, lien direct vers notice de bibliothèque ENS Rennes 16641 (notice non accessible lors de cette revue), édition pour les programmes 2013, roster complet confirmé par l'éditeur, [bibliographie des auteurs Inria](https://toccata.gitlabpages.inria.fr/toccata/publications/2013-book_bib.html) ISBN-10 équivalent 2212137001, et [catalogue institutionnel ESI](https://elibrary.esi-sba.dz/opac_css/index.php?id=771&lvl=notice_display) imprimé de 2013. Aucun ISBN de variante numérique attribué.
- **1940** : source IREMS avec cote physique « 03.5 FRA 25 », année et deuxième édition explicitement indiquées. L'édition papier 9782340100497 est distincte du numérique 9782340102743. La notice non datée 1708 reste séparée.
- **2569, 2636, 2909** : les PDF d'origine Rennes sont intitulés « Bibliothèque de l'Agrégation (rapport du jury - session 2007) »; les références datées et les manifestations imprimées correspondantes sont également corroborées dans le rapport 2019 et des catalogues institutionnels (revue 082). Pour 2909, la date 1995 est celle du volume français, pas celle des textes originaux de Turing. Le rôle de présentation de Girard est conservé sans modification de l'autorité existante.

## Cas différés

La présence d'un ISBN candidat dans un catalogue externe ne suffit pas lorsqu'on ne peut identifier de façon fiable la manifestation citée. Les réserves de 338 et des revues historiques sont conservées.

- Collisions ISBN-10/13 ou doublons exacts datés : 933/1026 Ulmer, 934/1025 Ulmer, 994/1021 Rombaldi, 980/1696 Escoffier, 796/1096 Marco analyse et 954/1098 physique, 834/1284 Ortiz, 498/2573 Benidir-Barret, 529/1834 Bories-Longuet, 466/2550 Arnaudiès, 632/1421 Eiden, 1676/2485 Rodot, 1662/1280 et 1689/1281 Monier, 1005/1945 Dreveton, 1344/1997 Pommellet, 767/2452, 769/2454 et 771/2456 Lehning, 691–693/2435–2437 Gastiaux, 690/3031 Gonnord-Tosel, 992/2471 Ouvrard, 914/1528 Serre, 924/2401 Teytaud, 972/559 Sage, 968/1032 Bostan. Aucun transfert, ajout en double ou fusion.
- Plusieurs formats imprimés pour un même millésime : 677 Garling ([éditeur Cambridge](https://www.cambridge.org/core/books/inequalities-a-journey-into-linear-analysis/7539631E0AED8DF9B44CDC4FA192532E)), 750 Rota ([copyright Cambridge](https://assets.cambridge.org/97805218/83894/copyright/9780521883894_copyright_info.pdf)), 583 Cohn ([INMABB](https://bam.inmabb-conicet.gob.ar/cgi-bin/koha/opac-detail.pl?biblionumber=3163)), 561–562 Casti (confusion ISBN volumes, relié, souple et coffrets 1992/1997), 717–719 Henrici (citation agrégée, [catalogue du coffret](https://bam.inmabb-conicet.gob.ar/cgi-bin/koha/opac-detail.pl?biblionumber=2656+shelfbrowse_itemnumber=3081)), 832 O'Rourke ([page auteur](https://www.science.smith.edu/~jorourke/books/compgeom.html)). Pas de choix arbitraire.
- 971 : une décision historique explicite distingue cette notice numérique de 560 (papier). L'ISBN-13 9782100738311 est imprimé, donc exclu pour 971. Le candidat 9782100744763 provient de [Google Books](https://books.google.com/books/about/Programmation_en_Python_pour_les_math%C3%A9m.html?id=KyZOCwAAQBAJ), sans corroboration suffisante du format numérique exact. Aucune modification.
- Média historiquement non précisé : 403 (nouvelle série MP/MPI 6e 2022), 1090 (Li 2e 2024), 1619 (Maisonneuve, ISBN papier 9782356710291 identifié dans revue 042, ne pas confondre avec autre notice), 1836 (papier/numérique), 1862 (Gardarin version 2003, recommandations et plusieurs tirages), 1995 (Lévy, papier/numérique distincts), 1998 (Kieffer 2e, citation CYU recherche par titre et édition non indiquée), 2171 (Connan), 2210 (Jolissaint, clé JOL16), 2215 (Legendre/Schwarzentruber, LS15), 2513 (Charvet), 2999 (Berger/Caravenna/Dai Pra). Les nouveaux ISBN papier externes ne résolvent pas à eux seuls ces anciennes réserves; les liens originaux ou médias effectifs restent à identifier. 1816 a une divergence 2016/2017 concernant le même livre.
- 965 Benzoni, date 2010 contre mention 2e et la véritable deuxième édition 2014 ; 797/798 Mascart/Stoka, rapports de jury reproduisent un même ISBN erroné pour deux tomes distincts, à résoudre individuellement; 829 Neveu, 928 Tortrat, 749 Krivine (ISBN Cassini ultérieur, incompatible avec PUF 1972). 2885 Sedgewick, réédition 2007 avec nouveau EAN selon le catalogue Chlef; ne pas prendre ce nouveau code pour le tirage de 2004. 2619 Chatelin : deux identifiants bibliographiques concurrents, revue 083. 2441–2443 Guinin/Aubonnet/Joppin : plusieurs témoins de seconde main, dates/rosters variables; preuve insuffisante pour fixer les ISBN de ces volumes.
- Années/éditions : 724 (1996/1999), 1045 (1999/2000), 2339 (1982/1995), et cas anciens 455–461 (dates d'origine, réimpressions et ISBN parfois différents), 496 (2004/2005/2006), 574 (2010/2011), 874 (publication 1999, copyright 2000). Aucun changement: l'année de publication ou l'édition exacte ne peuvent être déduites d'une notice commerciale générique ni de la date des exemplaires. Les autres réserves historiques 338 ne sont pas réouvertes.

## Vérification PostgreSQL

Base 338 archive SHA-256 `103b8d8e4b9deef75b939c0d091a7d943f9d82df77cd685d2b0fa21435efa578`; projection SHA-256 `95de4541d91c66a848f67d0229ad5534f59e6ca686b1d351a19fa2763fb3565c`. Lot CSV canonique (UTF-8, tabulations, nouvelles lignes, NULL vides) `23108dea20bc01ae1fc3c99d031074f8b8067b5419cd7769bcda427e996ebc72`.

| Mesure | Avant 338 | Après 339 |
|---|---:|---:|
| Notices | 2 320 | 2 320 |
| Liens/identifiants source | 3 221 | 3 221 |
| ISBN renseignés | 580 | 593 |
| ISBN manquants | 1 740 | 1 727 |
| Années manquantes | 1 331 | 1 331 |
| Éditions manquantes | 1 975 | 1 975 |
| Domaines NULL (mêmes identifiants) | 64 | 64 |
| Dépendances | 107 | 107 |
| Couples accessibles | 267 | 267 |
| Profondeur du graphe | 6 | 6 |

Les seules écritures sont sur `book_record.isbn`. Contrôles de collision sur les douze premiers chiffres ISBN-13 et l'équivalent ISBN-10 sans ponctuation, y compris à l'annulation; validation du checksum ISBN-13 dans le générateur. Vérification des titres, auteurs, éditeurs, année, édition et provenance avant chaque migration; transaction commune aux treize mises à jour. Pas d'inférence de date de tirage ni de modification d'un ISBN existant. Les tests précédents restent intacts.

- Génération depuis la racine : `python scripts/review/metadata_339.py catalogue338.json data/review/editions-339.csv` (fichier JSON de la projection 338 vérifiée).
- Prévisualisation annulée : `psql -X -f sql/data/339_metadata_preview.sql`.
- Application : `psql -X -f sql/data/339_metadata.sql`.
- Annulation : `psql -X -f sql/data/339_metadata_undo.sql`.
- Test autonome : `bash scripts/bash/restore_339_metadata_test.sh <binaires-pg17> <répertoire-isolé-inexistant>`.
