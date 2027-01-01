# Complétion des ISBN — checkpoint 360

## Périmètre et méthode

Les 27 dernières mentions historiques `4_DATE/MENTION_HISTORIQUE_A_RELIRE` (3040–3162) et les 28 premières `5_IDENTITE/MENTION_HISTORIQUE_A_RELIRE` (3–85) ont été revues, soit 55 notices (35 + 20 indépendamment). Les passages historiques précis et les citations originales ont été consultés. Certains pointeurs automatiques des petites notices correspondent en réalité aux numéros de batch, d'édition ou de volume ; leur présence n'est pas une preuve d'une revue individuelle ancienne. Une citation imprécise ou une année d'édition déduite ne prouvent pas le support. Les anciens refus sont maintenus sauf discriminant nouveau. La recherche d'une manifestation concurrente peut être négative sans prouver son inexistence. Les 54 réserves sont documentées individuellement dans `data/review/isbn-review-360.csv`.

## Un ajout seulement

| Notice | ISBN | Justification |
| --- | --- | --- |
| 3156 | 9780201853933 | Knuth, *The Art of Computer Programming: Generating All Tuples and Permutations*. Source Scribd donne explicitement « Volume 4, fascicule 2 ». La bibliographie personnelle Stanford de l'auteur indique le fascicule de 2005, ISBN10 0201853930, et distingue les fascicules de prépublication brochés du volume 4A relié ultérieur. InformIT confirme l'ISBN13 du livre, sans eBook distinct, et le catalogue de l'UPC confirme l'exact broché 2005. Aucune autre manifestation anglaise de ce fascicule ni aucun ISBN équivalent trouvé ; les éditions du volume 4A et traductions ne sont pas assimilées à cette référence. |

Exemples de réserves : 3040, 3045 et 3046 ISBN déjà affectés ; 3052 et 3062 papier/PDF distincts ; 3093 et 3137 plusieurs impressions/reliures ; 3158 MIT Press plusieurs reliures, 3159 et 3162 traductions françaises à identifiants concurrents ; 3161 imprimés et édition en ligne ; 3 titre mélange anglais/français et multiples éditions ; 10 « Polyèdres réguliers » attesté comme chapitre dans *Groupes, algèbres et géométrie*, pas de preuve de publication autonome ; 25 deux volumes ; 58 Demengel titre voisin 401 non discriminé ; 80 trois formats. Aucun transfert, aucun doublon ajouté. Aucun champ d'année, numéro d'édition, titre, crédit, domaine, source, stock ou relation changé. Les motifs et sources exacts figurent au CSV de revue.

## Résultat et vérifications

Base publiée 359 `6dc6a7a8887408a65658205320feda6ed4a27101`, projection de travail dérivée du 358 et des deux ajouts 359, SHA-256 `77840628455cd85f03d5dff4d7d8c93fe26e5eca428bd6614c46359f84ff83da`. Dump 359 restauré indépendamment avant application. SHA-256 canonique du lot `38dbf5612aa4d0855249b54025321984fff61728c6dea9b5f45a97d24c23353c`.

- 2 320 notices, 3 221 liens sources, 727 ISBN renseignés et 1 593 absents. 64 domaines, 1 328 années et 1 960 éditions non renseignés, inchangés.
- 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle.
- Sur les 1 717 lignes initiales : 124 ajouts cumulés, 1 070 réserves concrètes, 274 mentions historiques à relire (toutes priorité5), zéro référence `A_REVOIR`, 249 identités à préciser. Toutes les mentions historiques datées de priorité4 ont été examinées. Ne pas répéter les réserves sans preuve nouvelle.
- PostgreSQL 17.12 : archive 359 SHA valide, prévisualisation sans écriture ; cinq refus attendus (identité/provenance, collision ISBN-10 équivalente, annulation prématurée, répétition, modification manuelle). Le véritable point d'entrée de migration/restauration est exercé. Voir `logs/metadata/360_metadata_execution.md` pour le résultat final : premier essai interrompu car le test négatif affectait la même année 2005 ; générateur corrigé pour changer réellement la valeur, second essai application exacte, 21 empreintes protégées, annulation avec 23 empreintes identiques à la base, réapplication identique (exit 0).

Aucune publication distante, export, modification du site ni de ses données personnelles n'est exécutée par cette revue indépendante ; le déploiement 360 reste hors périmètre de la validation.
