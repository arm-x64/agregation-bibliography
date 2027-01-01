# Complétion des ISBN — checkpoint 357

## Périmètre et méthode

39 dernières références `5_IDENTITE/A_REVOIR` (IDs 2940–3196). Les citations originales CSV, le PDF Cachan et le HTML Agregorio conservés ont été vérifiés. Une citation générique ne prouve ni support ni impression. Les ajouts nécessitent un discriminant exact dans la source ou la seule manifestation papier documentée par éditeur/auteur et bibliothèques indépendantes, après recherche d'autres formats/éditions et vérification des doublons plausibles. Une recherche négative ne prouve pas l'absence de toute autre manifestation. Les 36 réserves sont documentées individuellement dans `data/review/isbn-review-357.csv`.

## Trois ajouts seulement

| Notice | ISBN | Justification |
| --- | --- | --- |
| 2948 | 9782729825676 | Goblot, *Algèbre linéaire*. Le PDF original Cachan cite explicitement Masson et Ellipses et insiste sur les différences des deux éditions. Seule Ellipses 2005 entièrement refondue documentée, ISBN éditeur exact et exemplaires USTO et Temouchent. Notice Masson 2274 et citation générique 1228 restent distinctes. |
| 3182 | 9782710803515 | Saporta, *Théories et méthodes de la statistique*. Titre intégral de la citation Scribd, auteur identifie le livre de 1978 Technip dans son CV, bibliothèques nationales tunisienne et CiNii, Batna/Laghouat donnent ISBN équivalent. BnF liste le titre. Pas d'autre édition ni format distinct trouvé ; ne pas inférer la lecture d'un exemplaire physique. |
| 3187 | 9780534030650 | Durrett, *Brownian motion and martingales in analysis*. Titre intégral source Scribd ; auteur Duke identifie Wadsworth 1984 et conseille la bibliothèque pour cet ancien ouvrage, distinct du livre ultérieur *Stochastic Calculus*. CIRM/KAIST exacts. Aucun autre ISBN ni manifestation commerciale trouvés ; les numérisations d'un imprimé ne créent pas un eISBN. |

Aucun champ d'année, numéro d'édition, titre, crédit, domaine, source, stock ou relation n'a été changé. Exemples de réserves : 2989/2990 plusieurs éditions anciennes antérieures à l'archive Cachan, 3071–3077 le HTML donne seulement le groupe « les 7 tomes » sans correspondance aux volumes individuels, 3144 deux parties, 3152 ISBN déjà affecté, 3192 première édition solo mais distinction papier/numérique. Aucun transfert ou fusion. Les motifs et sources exacts figurent au CSV de revue.

## Résultat et vérifications

Base publiée 356 `24fcde82373a19056bff929e7893192a3967f9c8`, projection de travail dérivée du 355 et des trois ajouts 356, SHA-256 `d8c30836746deb542afc4abc0b446e642af1f72b298e3ee500fa1f67a553102a`. Dump 356 restauré indépendamment avant application. SHA-256 canonique du lot `bc701c86c52c46c524ab0568838868a6301e74703ef10ae4fe5686c92b6adc25`.

- 2 320 notices, 3 221 liens sources, 720 ISBN renseignés et 1 600 absents. 64 domaines, 1 328 années et 1 960 éditions non renseignés, inchangés.
- 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle.
- Sur les 1 717 lignes initiales : 117 ajouts cumulés, 912 réserves concrètes, 439 mentions historiques à relire (137 priorité4, 302 priorité5), zéro référence `A_REVOIR`, 249 identités à préciser. La première passe des références non examinées est achevée, mais il reste à relire les mentions historiques et à préciser les identités ; ne pas réitérer une réserve sans preuve nouvelle.
- PostgreSQL 17.12 : archive 356 SHA valide, prévisualisation sans écriture ; cinq refus attendus (identité/provenance, collision ISBN-10 équivalente, annulation prématurée, répétition, modification manuelle). Le véritable point d'entrée de migration/restauration est exercé. Voir `logs/metadata/357_metadata_execution.md` pour le résultat final : application exacte, 21 empreintes protégées, annulation avec 23 empreintes identiques à la base, réapplication identique (exit 0).

Aucune publication distante, export, modification du site ni de ses données personnelles n'est exécutée par cette revue indépendante ; le déploiement 357 reste hors périmètre de la validation.
