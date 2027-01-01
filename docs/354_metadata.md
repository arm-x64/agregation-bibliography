# Complétion des ISBN — checkpoint 354

## Périmètre et méthode

55 références `5_IDENTITE/A_REVOIR` suivantes, IDs 413–1859, en deux cohortes indépendantes (35 + 20). Les citations originales ont été consultées dans les CSV et HTML archivés, ainsi que les liens et catalogues individuels utiles. Les recommandations sans date ni support ne prouvent pas l'identité d'une impression ; seules les manifestations explicitement attestées ou le seul papier documenté par éditeur et bibliothèque indépendante, après recherche d'autres formats/éditions et vérification des doublons plausibles, sont retenues. Une recherche négative ne prouve pas l'inexistence d'une manifestation non répertoriée. Les 47 autres références restent en réserve avec motif individualisé et preuve ou référence dans `data/review/isbn-review-354.csv`.

## Huit ajouts seulement

| Notice | ISBN | Justification |
| --- | --- | --- |
| 444 | 9782340013049 | Attili/Cheaytou, *Équations différentielles ordinaires avec applications*. Titre/credits malgré les coquilles de l'original, Ellipses et UniLaSalle/Biskra, seul papier 2016 identifié. |
| 1381 | 9782842252540 | Kostrikin/Manin, *Algèbre et géométrie linéaires*. Animathor cite précisément la traduction de Marc-Henri Dehon ; Cassini 2021 et ESTIN, seul papier de cette traduction identifié. |
| 1407 | 9782311405279 | Kortchemski/Mansuy, *Probabilités, 1ère et 2ème années*, Vuibert 2018 broché, auteur et ESTIN corroborent. |
| 1420 | 9782916352305 | Boyer, *Algèbre et géométries*, deux sources, description du livre dans Animathor, publication Calvage & Mounet et exemplaire Annaba 2015. Les notes de cours homonymes ne sont pas assimilées à l'édition commerciale. |
| 1426 | 9782729803162 | Burroni/Penon, *Topologie ou la géométrie du caoutchouc*, titre complet 300 exercices deuxième cycle, éditeur actuel/ancien catalogue et ENP, papier 2000. |
| 1783 | 9782729801809 | Rauch, *Les groupes finis et leurs représentations*, 3 sources, Ellipses 2000 seul broché documenté et 2 institutions. |
| 1826 | 9782340010055 | Dürr/Vie, *Programmation efficace*, titre français intégral, Besson/Naereen lien ENS Rennes (non accessible lors de revue), Ellipses 2016 et Chlef ; traduction anglaise 2021 exclue. |
| 1841 | 9782225810879 | Autebert, *Langages algébriques*, Besson référence à la malle physique et USTO Masson 1987, équivalent ISBN10/13 confirmé. Lien Koha ambigu également cité pour un autre titre, non retenu comme preuve d'identifiant. |

Aucun champ d'année, numéro d'édition, titre, crédit, domaine, source, stock ou relation n'a été changé. Exemples de réserves : Goudon 422 multiples éditions, Arveson et Axler plusieurs formats, Comtet agrégat de deux volumes, 1103/1110/1830 ressources électroniques non assimilées au papier, 1379 page éditeur complète inaccessible, 1428 EAN commercial sans corroboration institutionnelle exacte, 1730 ISBN déjà affecté, 1859 et 229 titres équivalents sans distinction. Pas de transfert ou fusion. Les motifs et sources exacts figurent au CSV de revue.

## Résultat et vérifications

Base publiée 353 `ced035f517dcb43e45c36e62941a77f44468aa67`, source `3b65d565fc0dd192e6f5662a66c6064f63bff1cc`, projection de travail dérivée du 352 public vérifié et des cinq ajouts 353, SHA-256 `4448669a1bb26965149e912213901467875f84b90470b34de4f4c05427e5504b`. Le dump 353 publié a été restauré indépendamment, vérifiant toutes les anciennes valeurs exactes. SHA-256 canonique du lot `9893a8a4e093d470ac4643b2bd9114e37ba0522891ab009e58674bc48bd23128`.

- 2 320 notices, 3 221 liens sources, 711 ISBN renseignés et 1 609 absents. 64 domaines, 1 328 années et 1 960 éditions non renseignés, inchangés.
- 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle.
- Sur les 1 717 lignes initiales : 108 ajouts cumulés, 772 réserves concrètes, 439 mentions historiques à relire (137 priorité4, 302 priorité5), 149 références à examiner priorité5, 249 identités à préciser. Les autres cohortes restent à examiner, sans réitérer une réserve sans preuve nouvelle.
- PostgreSQL 17.12 : archive 353 SHA valide, prévisualisation sans écriture ; cinq refus attendus (identité/provenance, collision ISBN-10 équivalente, annulation prématurée, répétition, modification manuelle). Application exacte, protection des champs non ciblés et 21 empreintes, contrôle du graphe, annulation avec 23 empreintes identiques à la base, réapplication identique : succès (exit 0). Le véritable point d'entrée de migration/restauration est exercé. Voir `logs/metadata/354_metadata_execution.md`.

Aucune publication distante, export, modification du site ni de ses données personnelles n'est exécutée par cette revue indépendante ; le déploiement 354 reste hors périmètre de la validation.
