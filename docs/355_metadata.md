# Complétion des ISBN — checkpoint 355

## Périmètre et méthode

55 références `5_IDENTITE/A_REVOIR` suivantes, IDs 1860–2082, en deux cohortes indépendantes (35 + 20). Les citations originales ont été consultées dans les CSV, PDF, annotations de liens et HTML archivés. Une recommandation générique ne prouve ni support ni impression ; seuls les identifiants explicitement discriminés par la source ou la seule manifestation papier documentée par l'éditeur et une bibliothèque indépendante, après recherche d'autres formats/éditions et vérification des doublons plausibles, sont retenus. Une recherche négative ne prouve pas l'absence de toute autre manifestation. Les 52 autres références restent en réserve avec motif individualisé et preuve ou référence dans `data/review/isbn-review-355.csv`.

## Trois ajouts seulement

| Notice | ISBN | Justification |
| --- | --- | --- |
| 1883 | 9782744076527 | La recommandation originale Paris-Saclay p.4 mentionne explicitement les illustrations en Scilab, discriminant la deuxième édition Pearson 2013 MPSI-PCSI des anciennes illustrations Maple/Mathematica. Le compte rendu APMEP contemporain, le catalogue physique de Chlef et le libraire confirment l'identifiant et le titre. Pas de preuve d'une copie individuelle ; aucune date/édition déduite dans la notice. |
| 1887 | 9782729809317 | Auliac/Caby, *Analyse pour le CAPES et l'agrégation interne de mathématiques*. Quatre citations dont la collection précise de NewMegaMaths ; Ellipses seul broché 2002 identifié, bibliographie IREM avec ISBN-10 équivalent, catalogue Saïda exemplaire. À distinguer du recueil complémentaire d'exercices 1677. |
| 1892 | 9782729893576 | Moisan/Chanet/Delmas/Tosel, manuel de mathématiques supérieures Analyse ; quatre crédits et titre précis dans l'original, Ellipses seul broché 1993 identifié, ENP exemplaire ISBN exact. |

Aucun champ d'année, numéro d'édition, titre, crédit, domaine, source, stock ou relation n'a été changé. Exemples de réserves : 1861/1869 lien Koha indifférencié, 1867/1873 plusieurs éditions, 1884 illustration Scilab non corroborée, 1890 deux éditions différentes, 1907–1910 et 1918–1924 agrégats de volumes sans correspondance individuelle, 1972 citation originale Algèbre 3 au lieu de 1, 2052–2053 et 2080–2082 recommandation globale de série et pas de titre/volume identifié, 2030 et 2051 ISBN déjà affectés. Aucun transfert ou fusion. Les motifs et sources exacts figurent au CSV de revue.

## Résultat et vérifications

Base publiée 354 `9e3102288945fab1d63e5de27aca288808eb144f`, source `eaed798c8eb18db5371bae11bd368df365a7fe6f`, projection de travail dérivée du 353 public vérifié et des huit ajouts 354, SHA-256 `785f3f1faa2a47b3709638f0e420bdfc40fe235360220dfcd188b3f116143bb6`. Le dump 354 est restauré indépendamment avant application. SHA-256 canonique du lot `0bcce4a11c5534766f3200b73f233eb5bd1b92f2839b7cb3591eb25426c501bd`.

- 2 320 notices, 3 221 liens sources, 714 ISBN renseignés et 1 606 absents. 64 domaines, 1 328 années et 1 960 éditions non renseignés, inchangés.
- 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle.
- Sur les 1 717 lignes initiales : 111 ajouts cumulés, 824 réserves concrètes, 439 mentions historiques à relire (137 priorité4, 302 priorité5), 94 références à examiner priorité5, 249 identités à préciser. Les autres cohortes restent à examiner, sans réitérer une réserve sans preuve nouvelle.
- PostgreSQL 17.12 : archive 354 SHA valide, prévisualisation sans écriture ; cinq refus attendus (identité/provenance, collision ISBN-10 équivalente, annulation prématurée, répétition, modification manuelle). Application exacte, préservation de 21 empreintes, annulation avec 23 empreintes identiques à la base, réapplication identique : succès (exit 0). Le véritable point d'entrée de migration/restauration est exercé. Voir `logs/metadata/355_metadata_execution.md` pour le résultat final.

Aucune publication distante, export, modification du site ni de ses données personnelles n'est exécutée par cette revue indépendante ; le déploiement 355 reste hors périmètre de la validation.
