# Checkpoint 397 — dates bibliographiques vérifiées

Le catalogue 396 comprend 2 320 notices, 3 221 citations, 107 dépendances, 795 ISBN, 1 208 années et 444 mentions d'édition. Ce lot poursuit la présélection 395 de 302 titres distinctifs sans ISBN ni année : dix notices vérifiées dans la tranche <2500, huit dans une revue indépendante de la tranche >2500. Ce n'est pas une nouvelle revue exhaustive des 302 notices. Aucun ISBN n'est recopié entre notices; aucune fusion, correction de titre, provenance, volume, auteur, éditeur ou stock.

## Décisions et réserve

Les preuves bibliographiques individuelles et les citations originales sont conservées dans `data/review/date-edition-decisions-397.csv`, les références consultées dans `logs/metadata/397_original_citations.txt`, les 10 pistes examinées mais non modifiées dans `data/review/date-edition-review-397.tsv` (dont quatre de revue indépendante). Les numéros de volumes ne constituent pas une mention d'édition et les dates retenues sont celles de la publication bibliographique, pas de l'exemplaire détenu.

- Debeaumarché (54/2310, volume 3 : analyse et géométrie différentielle, 2005 ; 343/2311, volume 4 : algèbre et géométrie, 2006) : le site d'origine Laura recommande explicitement les deux volumes, le catalogue donne les titres correspondants, l'éditeur et les bibliothèques attestent individuellement les deux volumes et leurs dates.
- Gostiaux (374) : tome 2 PUF 1993, IRMA et critique SMF contemporaine, le titre précise topologie et analyse réelle.
- Young/Gregory (956) : jury 2026 explicitement Dover, dont les deux volumes parus en 1988, distincts des originaux Addison-Wesley 1972/73. Pas d'attribution de tome ou d'ISBN.
- Dehornoy (1814) : exact titre *Mathématiques de l'informatique*, Dunod 2000, deux références originales et deux catalogues universitaires + éditeur. L'ISBN reste attribué à sa notice distincte.
- Autebert (1842) : titre exact *Calculabilité et décidabilité : une introduction*, Masson 1992, déposé légalement selon Tizi-Ouzou, ENSMA/Mostaganem corroborent. Aucun transfert de l'ISBN de l'ancienne ambiguïté de lien Koha.
- Meunier (2051 et 2814) : tome 3 et tome 2, références distinctes; 1998 bibliographique d'après BnF et notices commerciales précises. Aucun ordinal déduit de ces numéros de tome.
- Rombaldi (2362) : intitulé abrégé de l'ouvrage sur interpolation/approximation, unique titre de Vuibert pour cet auteur, 2005 attesté à USTO, Sétif et Adrar.
- Lehning (2776/2777/2779) : volumes Topologie et Intégration et sommation (1985), Analyse fonctionnelle (1988), titres individualisés dans l'ancienne bibliothèque de Rennes et bibliographie professionnelle corroborée.
- Malliavin (2800) : *Les groupes finis et leurs représentations complexes*, Masson 1981, catalogue national et compte rendu contemporain ; le volume d'exercices 1982 distinct.
- Mazet (2810) : *Algèbre et géométrie pour le CAPES et l'Agrégation*, Ellipses 1996, Publimath et USTO. L'en-tête éditeur donne un prénom différent de sa propre description et des autorités; citation Rennes P. Mazet, aucune correction de crédit.
- Mneimné (2819) : *Éléments de géométrie, actions de groupes*, Cassini 1997, éditeur et critique contemporaine dans la Gazette SMF.
- Chabanol/Ruch (2988) : citation ENS Cachan, ouvrage de modélisation 2016, exact binôme d'auteurs, éditeur, Publimath et catalogue universitaire.

Réserves maintenues : Tauvel (plusieurs éditions), Métivier (1987/1998), Madère (1997/1998), Legendre/Schwarzentruber (2014/2015), Francinou/Gianella (présentation distincte 1994/1997), Laville, Lehning dérivation, deux volumes anciens Gauthier-Villars. Les notices sans nouvelle décision restent disponibles dans la file et le TSV signale les cas à ne pas répéter sans nouvelle preuve.

## Contrôles

18 nouvelles années sur 18 notices, zéro changement ISBN et édition. Totaux 1 226 années (+234 depuis 384), 444 mentions d'édition, 795 ISBN. Sur 3 288 clés champ/notice : 2 867 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 318 ajouts cumulés. SHA-256 canonique 435ad6f52ca33b9e27e5947490b4272818a83e26021caa4c3d81741da6f574c1, CSV 726b86fa01dd848b23bdac37c48c43da70544cadb430fb188c67a2eebd283859, file 658676d883ed07a821f7cf7a9a043110e462aceb77d4ed7c08e5fcb3f31b5035.

La restauration PostgreSQL 17.12 indépendante (20 secondes) a réussi : prévisualisation, application, six refus attendus, annulation et réapplication; 21 empreintes hors métadonnées et 23 empreintes complètes après annulation, 64 domaines NULL préservés, aucune variation du graphe (107 arcs, 267 couples accessibles, zéro cycle). Voir [journal](../logs/metadata/397_metadata_execution.md) et `scripts/bash/restore_397_metadata_test.sh`. Aucun push, export ni déploiement par cet agent.
