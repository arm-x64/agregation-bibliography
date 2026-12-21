# Après Dantzer — 85 paires détectées après Cartan, 84 à examiner hors Allaire

Copie PostgreSQL 17.12 après `457fceb`. Les 113 paires de départ ont été recherchées séparément. Les quatre décisions positives sont documentées dans les rapports [Ralston](../../logs/131_ralston_merge_test.md), [Lang](../../logs/132_lang_merge_test.md), [Tenenbaum](../../logs/133_tenenbaum_merge_test.md) et [Dantzer](../../logs/134_dantzer_merge_test.md). Les réserves précédentes restent applicables en l’absence de preuve nouvelle.

Les deux colonnes de pages suivent l’ordre des fiches. J désigne le jury 2026, RA à RN les quatre PDF de Rennes (session 2007). Les autres fichiers figurent en fin de page. Les numéros du lecteur PDF proviennent du repérage par auteur, titre, tome et éditeur. Une page proposée ne prouve pas l’édition de l’exemplaire. Le point d’interrogation signale les deux passages absents du PDF AgregMaster d’une page (1129 et 1130). Pour 981 et 2496, HTML désigne la version archivée sous data/original/html du site indiqué.

## Contrôle des 109 paires à partir de 3bd11ec

Le [contrôle des citations](../../scripts/python/check_pair_sources.py) a confronté les identifiants et lignes d’import des 177 fiches au repérage automatique dans les PDF. Sur 262 liens distincts, 258 ont une page proposée, deux ont un passage retrouvé en HTML et deux restent sans passage. Une même citation peut intervenir dans plusieurs paires. Les résultats de recherche par titre et auteur ont servi à chercher une édition concurrente ou à préciser une réserve. Aucun rapprochement supplémentaire ne permet d’attribuer avec certitude la même édition et le même support aux deux fiches.

Le [rapport du jury interne 2020](https://interne.agreg.org/data/uploads/rapports/ai2020.pdf) est désigné par I20 avec la page du PDF. Ses ISBN documentent son propre fonds. Ils ne sont pas reportés sur Rennes 2007 ou sur le jury externe 2026. Les commandes et résultats PostgreSQL 17.12 figurent dans le [journal](../../logs/execution_log.md), exécutions resume135 à sources135.

## Détail par paire Les notices BnF servent à départager les éditions et les supports.

| Paire | Titre | Pages A | Pages B | Preuve manquante |
|---|---|---|---|---|
| 453–2994 | Analyse complexe | J 153 | RA 1, F25 2, F16 4, F3 1, F4 1, F7 535, F6 3, F14 14 | **Décision 135, conserver séparément.** 453 est attribuée à 2020 sur décision éditoriale. J ne date pas les deux exemplaires. 2994 reste en 2004 (Lamboley p. 535). [Contrôle](../../logs/135_amar_test.md) |
| 509–1129 | Géométrie tome 2 | J 157, RA 3 | F21 ?, F22 25, F4 1 | **Décision 136, conserver séparément.** F22 p. 25 donne 1977 pour 1129. 509 reste le tome Nathan de 1990. [Contrôle](../../logs/136_berger_test.md) |
| 607–1970 | Cours d’algèbre : primalité, divisibilité, codes | J 164 | F6 3, RD 1, F16 4, F22 25 | **Décision 137, conserver séparément.** 607 est attribuée à 2008 (ISBN dans I20 p. 51). 1970 reste en 1997. [Contrôle](../../logs/137_demazure_test.md) |
| 715–1014 | Les contre-exemples en mathématiques | J 171 | F12 3, F11 12, F13 2, F14 3, F4 9, F15 242, F3 6, F16 4, F17 3, F18 361 | [Décision 138](../../logs/138_hauchecorne_test.md). 715 fusionnée dans 1014 (2007). |
| 883–1020 | Éléments d’analyse réelle | J 181 | F18 361, F16 5, F3 9, F11 15, F17 3 | [Décision 139](../../logs/139_rombaldi_test.md). 883 fusionnée dans 1020 (2e édition, 2019). |
| 450–962 | Analyse numérique et optimisation | J 153 | J 188 | **Décision éditoriale définitive pour cette paire, conserver deux fiches.** 450 décrit les [deux exemplaires papier](https://agreg.org/data/uploads/rapports/rapport_2026.pdf#page=153), 962 la [bibliothèque numérique, section 5.2](https://agreg.org/data/uploads/rapports/rapport_2026.pdf#page=188). Aucun millésime attribué. Exclure cette paire des prochaines décisions même si l’audit la signale. |
| 464–2548 | Mathématiques. Première année de DEUG | J 154 | RA 1 | [Décision 140](../../logs/140_aribaud_test.md). Conserver séparément 464 (1995) et 2548 (1989). |
| 483–2560 | Algebra | J 155 | RA 2 | [Décision 141](../../logs/141_artin_test.md). Conserver séparément 483 (2011) et 2560 (1991). |
| 486–963 | Arithmétique et cryptologie | J 155 | J 188 | [Décision 142](../../logs/142_bailly_test.md). Conserver séparément 486 (papier, 2012) et 963 (numérique, 2020). |
| 487–2570 | Méthodes numériques | J 155 | RA 2 | [Décision 143](../../logs/143_bakhvalov_test.md). 2570 fusionnée dans 487 (MIR, 1976). |
| 494–2577 | Decrypted secrets. Methods and maxims of cryptology | J 156 | RA 2 | [Décision 144](../../logs/144_bauer_test.md). Conserver séparément 494 (2007) et 2577 (2002). |
| 501–965 | Calcul différentiel et équations différentielles | J 156 | J 188, F7 535, F3 26 | [Décision 145](../../logs/145_benzoni_test.md). 501 papier, deuxième édition de 2014. Conserver 965 séparément, millésime à vérifier. |
| 517–1603 | Mathématiques pour le CAPES et l’agrégation interne | J 157 | F18 360 | [Décision 146](../../logs/146_de_biasi_test.md). 517 fusionnée dans 1603 (2004). |
| 517–2410 | Mathématiques pour le CAPES et l’agrégation interne | J 157 | F4 1, F5 43 | [Décision 146](../../logs/146_de_biasi_test.md). 2410 (1998) reste distincte. |
| 519–2220 | Probability and measure | J 158 | F28 2, F4 2, F14 12, F6 4 | [Décision 147](../../logs/147_billingsley_test.md). 519 fusionnée dans 2220 (1995). |
| 519–3001 | Probability and measure | J 158 | F7 535 | [Décision 147](../../logs/147_billingsley_test.md). 3001 (2012) reste distincte. |
| 536–2598 | Groupes | J 159 | RA 3 | [Décision 148](../../logs/148_bouvier_test.md). 2598 fusionnée dans 536, deuxième édition revue et corrigée de 1979. |
| 541–2602 | Mécanique MP- PC.- Spéciales A. A’. B. B’. | J 159 | RA 4 | [Décision 149](../../logs/149_brousse_test.md). 2602 fusionnée dans 541, deuxième édition revue de 1968. |
| 544–2606 | Cours de Mécanique générale | J 159 | RA 4 | [Décision 150](../../logs/150_cabannes_test.md). 2606 fusionnée dans 544, deuxième édition de 1965. |
| 553–2609 | Théorie des corps | J 160 | RA 4 | [Décision 151](../../logs/151_carrega_test.md). 2609 fusionnée dans 553, nouvelle édition augmentée de 2001. |
| 557–2610 | Formes différentielles | J 160 | RA 4 | [Décision 152](../../logs/152_cartan_test.md). 557 (2007) et 2610 (1967) restent séparées. I20 p. 49 indique 9782705667023, attribué par Hermann au [Cours de calcul différentiel](https://www.editions-hermann.fr/livre/cours-de-calcul-differentiel-avec-exercices-henri-cartan). Voir [1967](https://catalogue.bnf.fr/ark:/12148/cb32941455n) et la [parution du 5 décembre 2007](https://www.editions-hermann.fr/livre/formes-differentielles-henri-cartan), ISBN 9782705667177. |
| 558–2613 | Théorie élémentaire des fonctions analytiques | J 160 | RA 4 | [Décision 153](../../logs/153_cartan_test.md). 2613 fusionnée dans 558 (1997). |
| 558–3008 | Théorie élémentaire des fonctions analytiques | J 160 | F7 535 | [Décision 153](../../logs/153_cartan_test.md). 3008 (1961) reste distincte. |
| 559–972 | Calcul mathématique avec SAGE | J 160 | J 188, F3 3 | La fiche 972 contient une référence numérique du jury 2026 (section 5.2). Garder séparé du papier. Retrouver la version de Sage, la liste complète des signataires et la date du tirage CreateSpace. |
| 560–971 | Programmation en Python pour les mathématiques | J 160 | J 188 | La fiche 971 contient une référence numérique du jury 2026 (section 5.2). Garder séparé du papier. Vérifier que 560 décrit bien la deuxième édition, notamment la version de Python. |
| 563–2615 | Digital image processing | J 161 | RA 4 | Rennes écrit CASTELMAN. Le jury interne indique l’ISBN de 1996. Vérifier le copyright des deux références pour exclure une édition antérieure. [cb37549909s](https://catalogue.bnf.fr/ark:/12148/cb37549909s) |
| 575–2620 | A concrete introduction to Higher Algebra | J 161 | RA 4 | Identifier le numéro d’édition Springer, notamment 1992 ou 2009. |
| 583–2627 | Algebra Volume 1 | J 162 | RA 5 | Le volume 1 ne suffit pas à identifier la révision Wiley de Cohn. |
| 589–2629 | Probabilités et statistiques | J 162 | RA 5 | Préciser le tome PUF, puis l’année. Comparer le premier volume de 1993 ou 1996 et le second de 1998. |
| 591–2633 | Exercices de probabilités | J 162 | RA 5 | Le jury p. 162 imprime COTRELL avec un seul T. Les deux citations ne précisent pas la révision Cassini. |
| 595–2637 | Introduction to Geometry | J 163 | RA 5 | Identifier la révision Wiley et le format du volume de Coxeter. |
| 596–2639 | Recueil de problèmes de calcul des probabilités | J 163 | RD 1 | Vérifier si le recueil est la seconde édition augmentée, voir Dacunha-Castelle. |
| 601–2644 | L’intégrale | J 163 | RD 1 | RD et I20 p. 51 distinguent deux lignes, PUF et Que sais-je ? PUF. J regroupe quatre exemplaires sous la seule mention PUF. Départager [228 pages, 1980](https://catalogue.bnf.fr/ark:/12148/cb34676980t) et [127 pages, 1986](https://catalogue.bnf.fr/ark:/12148/cb348711081). Rattacher chaque volume PUF à son tirage et vérifier le numéro d’édition. |
| 602–2646 | Formes quadratiques et groupes classiques | J 163 | RD 1 | Vérifier l’initiale originale et la mention de troisième édition, voir Deheuvels. |
| 615–2660 | Algèbre linéaire et géométrie élémentaire | J 164 | RD 2 | La troisième édition corrigée a 240 pages contre 224 pour le volume de 1964. [cb32983076t](https://catalogue.bnf.fr/ark:/12148/cb32983076t) [cb329830775](https://catalogue.bnf.fr/ark:/12148/cb329830775) |
| 616–2658 | Calcul infinitésimal | J 164, F3 4, F4 5, F5 43, F6 2 | RD 1 | Les 479 pages ne suffisent pas à différencier 1980 et 1992. Relever la mention de révision. [cb34652494r](https://catalogue.bnf.fr/ark:/12148/cb34652494r) [cb37284492w](https://catalogue.bnf.fr/ark:/12148/cb37284492w) |
| 617–2659 | Sur les groupes classiques | J 164 | RD 1 | Distinguer les fascicules de 83, 87 et 84 pages, dont une troisième édition corrigée. [cb32031204f](https://catalogue.bnf.fr/ark:/12148/cb32031204f) [cb32031205s](https://catalogue.bnf.fr/ark:/12148/cb32031205s) [cb329830864](https://catalogue.bnf.fr/ark:/12148/cb329830864) |
| 650–2683 | Mathématiques pour la licence | J 167 | RD 3 | Comparer les 230 pages de 1984 et les 244 de la deuxième édition revue de 1994. [cb34849226j](https://catalogue.bnf.fr/ark:/12148/cb34849226j) [cb357143290](https://catalogue.bnf.fr/ark:/12148/cb357143290) |
| 651–981 | Analyse numérique | J 167 | J 188, F3 18, F8 2, F9 HTML | [CY Tech](https://cytech.cyu.fr/acteurs/departement-mathematiques/preparation-a-lagregation-externe-en-mathematiques) cite Dunod 2013. J p. 188 précise la deuxième édition, J p. 167 ne date pas les deux exemplaires papier. La fiche 981 contient une référence numérique du jury 2026 (section 5.2). Garder séparé du papier. Attribuer 651 à la première édition ou à la deuxième de 2013. |
| 656–982 | Algèbre et calcul formel | J 167 | J 188 | La fiche 982 contient une référence numérique du jury 2026 (section 5.2). Garder séparé du papier. Vérifier la signature complète, notamment Odile Fleury dans la révision de 2023 par rapport à 2017. |
| 659–2691 | Exercices de mathématiques Oraux X-ens Algèbre 1 | J 167 | RD 3 | I20 p. 54 distingue 9782842250300 et 9782842251321. J ne donne aucun des deux. Le jury distingue Algèbre 1 chez Cassini du volume Masson. Distinguer aussi le volume Cassini de 2001 de la deuxième édition revue et augmentée. [cb38914140q](https://catalogue.bnf.fr/ark:/12148/cb38914140q) [cb437090426](https://catalogue.bnf.fr/ark:/12148/cb437090426) |
| 659–3018 | Exercices de mathématiques Oraux X-ens Algèbre 1 | J 167 | F4 7, F7 536, F13 2 | I20 p. 54 distingue 9782842250300 et 9782842251321. J ne donne aucun des deux. Le jury distingue Algèbre 1 chez Cassini du volume Masson. Distinguer aussi le volume Cassini de 2001 de la deuxième édition revue et augmentée. [cb38914140q](https://catalogue.bnf.fr/ark:/12148/cb38914140q) [cb437090426](https://catalogue.bnf.fr/ark:/12148/cb437090426) |
| 662–3019 | Exercices de mathématiques Oraux X-ens Analyse 1 | J 167 | F7 536, F4 7, F13 2 | La mention Analyse 1 est vérifiée p. 167. Comparer les 296 pages de 2003 aux 310 de la deuxième édition de 2007. [cb390366877](https://catalogue.bnf.fr/ark:/12148/cb390366877) [cb43709020w](https://catalogue.bnf.fr/ark:/12148/cb43709020w) |
| 663–3020 | Exercices de mathématiques Oraux X-ens Analyse 2 | J 168 | F7 536, F4 7, F13 2 | Analyse 2 est vérifié p. 168. Vérifier si les exemplaires correspondent à la deuxième édition de 2009 ou à la troisième de 2013. [cb43709013m](https://catalogue.bnf.fr/ark:/12148/cb43709013m) [cb44282698q](https://catalogue.bnf.fr/ark:/12148/cb44282698q) |
| 667–1130 | Méthodes modernes en géométrie | J 168 | F5 47, F21 ?, F4 7 | Comparer les 408 pages de 1996 et la troisième édition augmentée de 2010. Rennes précède celle-ci, sans indiquer le tirage précédent. [cb35837364t](https://catalogue.bnf.fr/ark:/12148/cb35837364t) [cb42222841s](https://catalogue.bnf.fr/ark:/12148/cb42222841s) |
| 667–2696 | Méthodes modernes en géométrie | J 168 | RD 3 | Comparer les 408 pages de 1996 et la troisième édition augmentée de 2010. Rennes précède celle-ci, sans indiquer le tirage précédent. [cb35837364t](https://catalogue.bnf.fr/ark:/12148/cb35837364t) [cb42222841s](https://catalogue.bnf.fr/ark:/12148/cb42222841s) |
| 669–2699 | A polynomial approach to linear algebra | J 168 | RD 3 | Identifier le tirage et le support Springer de 1996 ou 2012. |
| 672–3022 | Mesure, Intégration, Probabilités | J 168 | F7 536, F3 27 | [Décision 174](../../logs/174_gallouet_test.md). Fiches séparées, 2013 attribué à 672. |
| 676–1009 | De l’intégration aux probabilités | J 168 | F11 9 | [Décision 175](../../logs/175_garet_test.md). Papier 676, numérique 3204, parution 2011 sur 2217. |
| 676–2217 | De l’intégration aux probabilités | J 168 | F3 5, F14 11, F8 2, F14 11, F28 2, J 188 | [Décision 175](../../logs/175_garet_test.md). Papier 676, numérique 3204, parution 2011 sur 2217. |
| 676–3023 | De l’intégration aux probabilités | J 168 | F7 536 | [Décision 175](../../logs/175_garet_test.md). Papier 676, numérique 3204, parution 2011 sur 2217. |
| 687–2434 | Cours d’Algèbre | J 169 | F5 44 |  [Décision 176](../../logs/176_godement_test.md). Fusion sous 687 (1966). |
| 687–2707 | Cours d’Algèbre | J 169 | RD 4 |  [Décision 176](../../logs/176_godement_test.md). Fusion sous 687 (1966). |
| 688–2711 | Matrix computations | J 169 | RD 4 |  [Décision 177](../../logs/177_golub_test.md). Fusion en 1996 sur 688. |
| 714–2736 | An introduction to the theory of numbers | J 171 | RH 1 | [Décision 178](../../logs/178_hardy_test.md). 714 (2008) et 2736 (1979) séparées. |
| 715–3149 | Les contre-exemples en mathématiques | J 171 | F6 3 | [Décision 138](../../logs/138_hauchecorne_test.md). 3149 (1988) reste distincte. |
| 735–2752 | Séries de Fourier et ondelettes | J 172 | RH 2 | [Décision 179](../../logs/179_kahane_test.md). 735 (2016) et 2752 (1998) séparées. |
| 737–2388 | Épreuve orale d’exemples et d’exercices : Agrégation interne/CAERPA mathématiques | J 172 | F5 44, F5 44 | [Décision 180](../../logs/180_ketrane_test.md). Fusion sous 737 (2016). |
| 749–2763 | Théorie axiomatique des ensembles | J 173 | RH 2 | [Décision 181](../../logs/181_krivine_test.md). Fusion sous 749 (1972). |
| 755–2770 | Algebra | J 173 | RH 2 | [Décision 182](../../logs/182_lang_test.md). Fusion sous 755 (1993). |
| 785–2795 | Algebraic combinatorics on words | J 175 | RH 3 | [Décision 183](../../logs/183_lothaire_test.md). Fusion sous 785 (relié, 2002). |
| 788–2798 | Introduction to optimal control theory | J 175 | RH 3 | [Décision 184](../../logs/184_macki_test.md). Fusion sous 788 (relié, 1982). |
| 826–2834 | Le théorème de Gödel | J 177 | RN 1 | [Décision 185](../../logs/185_nagel_test.md). Fusion sous 826 (grand format, 1989). |
| 828–2836 | Base mathématique du calcul des probabilités | J 178 | RN 1 | [Décision 186](../../logs/186_neveu_test.md). Fusion sous 828 (1970), titre corrigé au pluriel. |
| 833–2839 | Differential geometry | J 178 | RN 1 | [Décision 187](../../logs/187_oprea_test.md). Fusion sous 833 (1997), titre complet rétabli. |
| 882–994 | Analyse matricielle | J 181 | J 189, F3 9, F10 5 | La fiche 994 contient une référence numérique du jury 2026 (section 5.2). Garder séparé du papier. Rattacher les deux références sans date à une édition précise avant de les associer à la deuxième de 994. |
| 882–2868 | Analyse matricielle | J 181 | RN 2 | Hors support numérique, identifier les 304 pages de 1999 ou la deuxième édition augmentée de 2019. [cb371058885](https://catalogue.bnf.fr/ark:/12148/cb371058885) [cb457900189](https://catalogue.bnf.fr/ark:/12148/cb457900189) |
| 885–2490 | Thèmes pour l’Agrégation de mathématiques | J 181 | F25 8, F5 45, F13 2, RN 2 | 2490 identifie la première édition. Vérifier si 885 inclut les trois chapitres ajoutés en 2019. |
| 892–2871 | Analyse réelle et complexe | J 182 | RN 2 | Identifier la traduction et la révision Masson, notamment 1975 ou 1998. |
| 897–3059 | Topologie, calcul différentiel et variable complexe | J 182 | F7 537 | Le millésime cité 2008 ne précise pas le tirage. Comparer avec le dépôt de 2007 et la troisième édition de 2026. [cb41003139n](https://catalogue.bnf.fr/ark:/12148/cb41003139n) [cb488682100](https://catalogue.bnf.fr/ark:/12148/cb488682100) |
| 915–1631 | Cours d’arithmétique | J 183 | F6 1, F3 10, F4 17, F18 361, F24 3, F25 6 | Dater les deux citations abrégées et vérifier leur rattachement à la quatrième édition PUF. |
| 915–2888 | Cours d’arithmétique | J 183 | RN 3 | Dater les deux citations abrégées et vérifier leur rattachement à la quatrième édition PUF. |
| 917–1320 | Mathématiques générales pour l’agrégation | J 185 | F4 17, F15 243 | Masson a publié le titre en 1992 [BnF](https://catalogue.bnf.fr/ark:/12148/cb35510136d) et la seconde édition en 1997 [BnF](https://catalogue.bnf.fr/ark:/12148/cb36170258p). Contrôler les millésimes 1995 et 2007 des citations en regard des pages de titre. |
| 917–2505 | Mathématiques générales pour l’agrégation | J 185 | F5 46 | Masson a publié le titre en 1992 [BnF](https://catalogue.bnf.fr/ark:/12148/cb35510136d) et la seconde édition en 1997 [BnF](https://catalogue.bnf.fr/ark:/12148/cb36170258p). Contrôler les millésimes 1995 et 2007 des citations en regard des pages de titre. |
| 917–2896 | Mathématiques générales pour l’agrégation | J 185 | RN 3 | Masson a publié le titre en 1992 [BnF](https://catalogue.bnf.fr/ark:/12148/cb35510136d) et la seconde édition en 1997 [BnF](https://catalogue.bnf.fr/ark:/12148/cb36170258p). Contrôler les millésimes 1995 et 2007 des citations en regard des pages de titre. |
| 925–2508 | Géométries affine, projective et euclidienne | J 185 | F5 46 | Même ISBN 2-7056-1408-7 pour 1983 [BnF](https://catalogue.bnf.fr/ark:/12148/cb34781728b) et 1988 [BnF](https://catalogue.bnf.fr/ark:/12148/cb37360754z). Identifier la nouvelle présentation de 1988 sur les volumes. |
| 925–2903 | Géométries affine, projective et euclidienne | J 185 | RN 4 | Même ISBN 2-7056-1408-7 pour 1983 [BnF](https://catalogue.bnf.fr/ark:/12148/cb34781728b) et 1988 [BnF](https://catalogue.bnf.fr/ark:/12148/cb37360754z). Identifier la nouvelle présentation de 1988 sur les volumes. |
| 926–2904 | Mathématiques générales : exercices avec solutions | J 185 | RN 4 | Distinguer Bréal 1991 de la révision de 1995. |
| 933–1534 | Théorie des groupes | J 186 | F18 361, F23 1, F3 17, F15 243, F16 2, F24 3 | La fiche de 2012 ne permet pas de dater le volume du jury, qui pourrait être la deuxième édition enrichie de 2021. [cb43526394m](https://catalogue.bnf.fr/ark:/12148/cb43526394m) [cb468483159](https://catalogue.bnf.fr/ark:/12148/cb468483159) |
| 937–2913 | Cours d’Analyse Mathématique de l’Agrégation | J 186 | RN 4 | Le jury interne indique la deuxième édition. Vérifier 199 pages en 1992 ou 212 en 1994 pour les deux citations abrégées. [cb36209529t](https://catalogue.bnf.fr/ark:/12148/cb36209529t) [cb36150906z](https://catalogue.bnf.fr/ark:/12148/cb36150906z) |
| 938–997 | Exercices et problèmes de cryptographie | J 186 | J 189 | La fiche 997 contient une référence numérique du jury 2026 (section 5.2). Garder séparé du papier. Contrôler la mention de troisième édition sur le volume Dunod 938. |
| 941–3063 | Topologie et analyse fonctionnelle | J 186 | F7 537 | La référence de 2012 ne date pas la fiche 941. Comparer les volumes de 449, 526 et 568 pages. [cb36154418j](https://catalogue.bnf.fr/ark:/12148/cb36154418j) [cb390608300](https://catalogue.bnf.fr/ark:/12148/cb390608300) [cb42654141n](https://catalogue.bnf.fr/ark:/12148/cb42654141n) |
| 994–2868 | Analyse matricielle | J 189, F3 9, F10 5 | RN 2 | La fiche 994 contient une référence numérique du jury 2026 (section 5.2). Garder séparé du papier. Rattacher les deux références sans date à une édition précise avant de les associer à la deuxième de 994. |
| 1030–2587 | Mathematical statistics | J 157 | RA 3 | Déterminer si la mention abrégée vise le volume de 1977 ou le volume I de la deuxième édition de 2001. |
| 1031–2589 | Discrete mathematics | J 158 | RA 3 | Relever le numéro d’édition Oxford et le format du manuel de Biggs. |
| 1049–1108 | Modern computer algebra | J 169, J 169 | F19 1, F20 4 | Contrôler le numéro d’édition du volume du jury avant de l’associer à la deuxième de 2003. [cb37755791v](https://catalogue.bnf.fr/ark:/12148/cb37755791v) [cb390191337](https://catalogue.bnf.fr/ark:/12148/cb390191337) [cb435331607](https://catalogue.bnf.fr/ark:/12148/cb435331607) |
| 1067–2496 | Théorie algébrique des nombres | J 183, J 183 | F6 1, F5 45, F16 HTML, F3 17 | La bibliographie de Laura Gay confirme « Samuel : Théorie algébrique des nombres » sans année ni édition. Vérifier la deuxième édition Hermann de 1971 sur les deux références sans date, indépendamment de Géométrie projective. |
| 1067–2875 | Théorie algébrique des nombres | J 183, J 183 | RN 2 | Vérifier la deuxième édition Hermann de 1971 sur les deux références sans date, indépendamment de Géométrie projective. |
| 1071–2893 | Topologie et analyse | J 184 | RN 3 | Les deux PDF omettent le niveau. Comparer XI-323 pages en 2001 aux nouvelles présentations de 324 pages en 2004 et 2020. [cb37642558c](https://catalogue.bnf.fr/ark:/12148/cb37642558c) [cb39907089f](https://catalogue.bnf.fr/ark:/12148/cb39907089f) [cb466969573](https://catalogue.bnf.fr/ark:/12148/cb466969573) |
| 1080–2895 | Exercices d’algèbre | J 184 | RN 3 | Seul le recueil Cassini est concerné. Le titre reste identique entre l’édition de 2001 et la deuxième revue et corrigée. [cb37692899t](https://catalogue.bnf.fr/ark:/12148/cb37692899t) [cb43709059x](https://catalogue.bnf.fr/ark:/12148/cb43709059x) |
| 1082–1531 | Cours de Géométrie | J 184 | F15 243 | Le même titre Dunod existe en 491 pages en 2000 et 388 en 2001. La deuxième édition de 2005 est intitulée Géométrie. Vérifier l’ISBN de chaque référence. [cb371814564](https://catalogue.bnf.fr/ark:/12148/cb371814564) [cb38818930d](https://catalogue.bnf.fr/ark:/12148/cb38818930d) [cb400058257](https://catalogue.bnf.fr/ark:/12148/cb400058257) |
| 1082–1632 | Cours de Géométrie | J 184 | F18 361 | Le même titre Dunod existe en 491 pages en 2000 et 388 en 2001. La deuxième édition de 2005 est intitulée Géométrie. Vérifier l’ISBN de chaque référence. [cb371814564](https://catalogue.bnf.fr/ark:/12148/cb371814564) [cb38818930d](https://catalogue.bnf.fr/ark:/12148/cb38818930d) [cb400058257](https://catalogue.bnf.fr/ark:/12148/cb400058257) |
| 1082–2898 | Cours de Géométrie | J 184 | RN 3 | Le même titre Dunod existe en 491 pages en 2000 et 388 en 2001. La deuxième édition de 2005 est intitulée Géométrie. Vérifier l’ISBN de chaque référence. [cb371814564](https://catalogue.bnf.fr/ark:/12148/cb371814564) [cb38818930d](https://catalogue.bnf.fr/ark:/12148/cb38818930d) [cb400058257](https://catalogue.bnf.fr/ark:/12148/cb400058257) |
| 1084–1634 | Corps commutatifs et théorie de Galois | J 184 | F26 19, F18 361, F3 10, F4 17 | Décision de maintien séparé conservée. Le jury 2026 ne donne ni année ni ISBN pour son exemplaire. Voir duplicate_edition_holds.md. |
| 1085–2922 | A course of modern analysis | J 186 | RN 4 | Relever le numéro d’édition Cambridge et distinguer le fac-similé du texte révisé. |
| 1086–2923 | Generatingfunctionology | J 187, J 187 | RN 4 | Distinguer les éditions Academic Press de 1990 et 1994. |
| 1130–2696 | Méthodes modernes en géométrie | F5 47, F21 ?, F4 7 | RD 3 | Comparer les 408 pages de 1996 et la troisième édition augmentée de 2010. Rennes précède celle-ci, sans indiquer le tirage précédent. [cb35837364t](https://catalogue.bnf.fr/ark:/12148/cb35837364t) [cb42222841s](https://catalogue.bnf.fr/ark:/12148/cb42222841s) |
| 1320–2896 | Mathématiques générales pour l'agrégation | F4 17, F15 243 | RN 3 | Masson a publié le titre en 1992 [BnF](https://catalogue.bnf.fr/ark:/12148/cb35510136d) et la seconde édition en 1997 [BnF](https://catalogue.bnf.fr/ark:/12148/cb36170258p). Contrôler les millésimes 1995 et 2007 des citations en regard des pages de titre. |
| 1531–2898 | Cours de géométrie | F15 243 | RN 3 | Le même titre Dunod existe en 491 pages en 2000 et 388 en 2001. La deuxième édition de 2005 est intitulée Géométrie. Vérifier l’ISBN de chaque référence. [cb371814564](https://catalogue.bnf.fr/ark:/12148/cb371814564) [cb38818930d](https://catalogue.bnf.fr/ark:/12148/cb38818930d) [cb400058257](https://catalogue.bnf.fr/ark:/12148/cb400058257) |
| 1535–2928 | Cours de cryptographie | F4 18, F3 16, F15 243, J 187 | RN 5 | Rennes 2007 précède le millésime 2017 de la référence Barrier. La notice Cassini 2000 ne permet pas d’établir qu’il s’agit du même tirage. [cb37759714c](https://catalogue.bnf.fr/ark:/12148/cb37759714c) |
| 1631–2888 | Cours d’arithmétique | F6 1, F3 10, F4 17, F18 361, F24 3, F25 6 | RN 3 | Dater les deux citations abrégées et vérifier leur rattachement à la quatrième édition PUF. |
| 1632–2898 | Cours de géométrie | F18 361 | RN 3 | Le même titre Dunod existe en 491 pages en 2000 et 388 en 2001. La deuxième édition de 2005 est intitulée Géométrie. Vérifier l’ISBN de chaque référence. [cb371814564](https://catalogue.bnf.fr/ark:/12148/cb371814564) [cb38818930d](https://catalogue.bnf.fr/ark:/12148/cb38818930d) [cb400058257](https://catalogue.bnf.fr/ark:/12148/cb400058257) |
| 2434–2707 | Cours d'algèbre | F5 44 | RD 4 |  [Décision 176](../../logs/176_godement_test.md). Fusion sous 687 (1966). |
| 2496–2875 | Théorie algébrique des nombres | F6 1, F5 45, F16 HTML, F3 17 | RN 2 | La bibliographie de Laura Gay confirme « Samuel : Théorie algébrique des nombres » sans année ni édition. Vérifier la deuxième édition Hermann de 1971 sur les deux références sans date, indépendamment de Géométrie projective. |
| 2505–2896 | Mathématiques générales pour l'agrégation | F5 46 | RN 3 | Masson a publié le titre en 1992 [BnF](https://catalogue.bnf.fr/ark:/12148/cb35510136d) et la seconde édition en 1997 [BnF](https://catalogue.bnf.fr/ark:/12148/cb36170258p). Contrôler les millésimes 1995 et 2007 des citations en regard des pages de titre. |
| 2508–2903 | Géométries affine, projective et euclidienne | F5 46 | RN 4 | Même ISBN 2-7056-1408-7 pour 1983 [BnF](https://catalogue.bnf.fr/ark:/12148/cb34781728b) et 1988 [BnF](https://catalogue.bnf.fr/ark:/12148/cb37360754z). Identifier la nouvelle présentation de 1988 sur les volumes. |
| 2613–3008 | Théorie élémentaire des fonctions analytiques | RA 4 | F7 535 | [Décision 153](../../logs/153_cartan_test.md). 3008 (1961) reste distincte. |
| 2691–3018 | Exercices de Mathématiques, Oraux X-ENS Algèbre 1 | RD 3 | F4 7, F7 536, F13 2 | [Sétif](https://catalogue-biblio.univ-setif.dz/pmb-tech/opac_css/index.php?id=7775&lvl=notice_display) décrit une deuxième édition de 2007 sous 9782842251321. RD ne donne que le titre et Cassini. La session 2007 ne date pas le livre. Rennes cite le tome en 2007, Lamboley donne aussi 2007. [cb38914140q](https://catalogue.bnf.fr/ark:/12148/cb38914140q) [cb437090426](https://catalogue.bnf.fr/ark:/12148/cb437090426) |
| 2789–3037 | Cours de Mathématiques : Tome 2 : Analyse | RH 3 | F7 536, F3 27 | La quatrième édition est déjà signalée en 1977. La citation de 1993 ne prouve pas l’édition du tome 2 de Rennes. [cb345945914](https://catalogue.bnf.fr/ark:/12148/cb345945914) |

## Fichiers dans data/original/pdf

- F1 · `agreg.org__data__uploads__rapports__rapport_2026.pdf`
- F2 · `web.archive.org__web__20100814235126__http__agreg-maths.univ-rennes1.fr__bibli.htm--A.pdf`
- F3 · `agreg-maths.fr__livres.pdf`
- F4 · `agregmaths.free.fr__doc__divers__malle-lyon.pdf`
- F5 · `sites.google.com__view__newmegamaths__agregation.pdf`
- F6 · `www.scribd.com__document__916078441__Bibliographie-Pour-l-Agregation.pdf`
- F7 · `webusers.imj-prg.fr__jimmy.lamboley__fichiers__Poly-Agreg.pdf`
- F8 · `riche.perso.math.cnrs.fr__livres.pdf`
- F9 · `cytech.cyu.fr__acteurs__departement-mathematiques__preparation-a-lagregation-externe-en-mathematiques.pdf`
- F10 · `imo.universite-paris-saclay.fr__damien.thomine__fr__archives__Enseignement2223__AgregationInterne__InformationsRentree.pdf`
- F11 · `agreg.skyost.eu__bibliographie.pdf`
- F12 · `agregmaths.free.fr__page=livres.pdf`
- F13 · `maths.ac-noumea.nc__IMG__pdf__bibliographie-agreg-int-maths.pdf`
- F14 · `animathor.fr__blog__bibliographie-mathematique-l3-magistere.pdf`
- F15 · `antoinebarrier.pages-perso.free.fr__fr__documents__agregation__agreg_lecons.pdf`
- F16 · `sites.google.com__site__lauragaymath__agregation__bibliographie.pdf`
- F17 · `megamathsblog.blogspot.com__2018__05__ils-ont-reussi-lagregation-interne-2018.pdf`
- F18 · `coindesmaths.fr__files__agreg__livre.pdf`
- F19 · `agreg.math.upmc.fr__optionC2027.pdf`
- F20 · `nthiery.github.io__agregation.pdf`
- F21 · `agregmaster.fr__blog__bibliographie-ideale-agregation.pdf`
- F22 · `jill-jenn.net___static__dog.pdf`
- F23 · `perso.ens-rennes.fr__pierre.le-barbenchon__ref.pdf`
- F24 · `web.archive.org__web__20221024215927__https__minerve.bretagne.ens-cachan.fr__images__Biblioagreg.pdf`
- F25 · `github.com__Naereen__Bibliographie-agregation-maths-option-info__blob__main__references.pdf`
- F26 · `benjamin.dadoun.free.fr__couplages.pdf`
- F27 · `web.archive.org__web__20100814235126__http__agreg-maths.univ-rennes1.fr__bibli.htm--D.pdf`
- F28 · `perso.lpsm.paris__~ozindy__Agregation_optionA_2017.pdf`
- F29 · `web.archive.org__web__20100814235126__http__agreg-maths.univ-rennes1.fr__bibli.htm--N.pdf`
- F30 · `web.archive.org__web__20100814235126__http__agreg-maths.univ-rennes1.fr__bibli.htm--H.pdf`
