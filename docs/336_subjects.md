# 336 · Domaines généralistes et notices restant à identifier

Le [CSV des décisions](../data/review/domaines-336.csv) renseigne **151 sujets auparavant NULL**, dont **129 Mathématiques générales** et 22 domaines plus précis. Aucun ouvrage, lien aux sources ou lien de dépendance n'est ajouté, supprimé ou fusionné dans ce lot.

## Distinguer une ressource généraliste d'une notice mal identifiée

Cette nouvelle catégorie de décision prolonge la [nomenclature 328](328_subjects.md) et les lots précédents, notamment [334](334_subjects.md) et [335](335_subjects.md). Le libellé exact **Mathématiques générales**, présent pour neuf notices dans le catalogue 335, indique un contenu réellement transversal et identifiable. Il ne signifie ni « sujet inconnu », ni « contient toutes les leçons d'agrégation ». Le filtre dédié de l'explorateur doit reconnaître exactement cette valeur ; une absence de sujet reste une valeur SQL NULL distincte.

L'étiquette est réservée à des cours couvrant plusieurs thèmes d'un niveau, recueils de problèmes multi-domaines, manuels complets de préparation aux concours et annales ou rapports mathématiques explicitement identifiés. Le format (cours, exercices, rapport, annales, olympiades) n'est pas assimilé à une nouvelle discipline : le CSV et le titre existant le précisent. Le titre d'une série n'autorise pas à considérer chaque tome thématique comme généraliste.

Le [générateur](../scripts/review/subjects_336.py) exige la projection 335, source `9c581d9914f3bb9ae62df1d5cef265632584bec1`, SHA-256 `4e89dbd789830102aa5479e6d61bf778c670473d0061fbca46e0386ba5b2f348`, et utilise une liste d'identifiants revus individuellement, sans attribution automatique par mots-clés. La migration vérifie ensuite l'identité complète de chaque notice et l'existence de sa provenance dans la restauration PostgreSQL.

Sur les 151 décisions, 68 disposent de liens externes de corroboration thématique (éditeur, auteur, établissement documentaire, rapport du jury, libraire ou référence d'origine explicitant le contenu), et 83 reposent sur les titres/sous-titres/volumes suffisamment explicites. Les 104 notices sélectionnées sans ISBN le demeurent ; aucune édition, manifestation, date, identité d'auteur ni autre donnée bibliographique ne sont inférées ou corrigées. Les notices similaires demeurent distinctes.

## Exemples et exclusions

- **Cours complets** : Ramis/Warusfel Tout-en-un Licence 1–3 (375, 413, 866–868, 1700, 2009–2011), Deschamps Tout-en-un CPGE, Dixmier premier cycle (620/621/2663/2664), Bass tomes 1 et 2 (491/492/2575/2576). Les sommaires des éditeurs et catalogues institutionnels confirment les thèmes multiples sans déduire une édition précise.
- **Recueils de problèmes** : *Proofs from THE BOOK* / *Raisonnements divins* d'Aigner et Ziegler (3/3147/3148), *Les contre-exemples en mathématiques* de Hauchecorne (2196/3149), *Un max de math* de Zavidovique (957/3065), *Le jardin d'Eiden* (633), *Solutions d'expert* de Engel (635/636) et *Quelques aspects des mathématiques actuelles* (634) sont corroborés par leurs sommaires ou descriptions thématiques. *Le Frido* (2386) est un cours transversal d'après son auteur.
- **Préparation aux concours** : le titre *Objectif agrégation* (1542/1650/1994) est confirmé par l'auteur et l'éditeur ; les annales et rapports explicitement mathématiques (p. ex. 440, 1655/1656, 1925–1928) relèvent des Mathématiques générales. Les trois notices de *131 développements pour l'oral* (341/1944/2387) énoncent deux disciplines et reçoivent Mathématiques; informatique, corroboré par Dunod et la page auteur.
- **Vérifier plutôt que généraliser** : malgré son titre, le 2505 Tauvel *Mathématiques générales pour l'agrégation* traite principalement d'algèbre et de géométrie (notice universitaire de la seconde édition), d'où Algèbre; géométrie. Le 349 Boyer reçoit Théorie des nombres selon sa page d'auteur et la BU Lyon 1 ; le 448 Aldon Didactique des mathématiques; TICE, sans résoudre la question de l'éditeur (deux éditions ENS confirment la matière). 783 Liret reçoit Algèbre; analyse, 807/2051 Meunier tome 3 également ; le tome 2 (806/2814) est généraliste, non assimilé à ce tome 3. 572 *Leçons de mathématiques d'aujourd'hui* tome 2 est axé nombres et mathématiques appliquées ; les autres tomes retenus sont des panoramas de plusieurs disciplines. 146/888 Rousseau–Saint-Aubin et 954 Abgrall et coll. sont des ouvrages explicitement de mathématiques appliquées, non des cours généraux.
- **Maintien de 103 sujets NULL** : 300 Biasi reste trop générique sans édition (il existe un volume séparé de compléments d'algèbre et géométrie), tandis que 1603/1651 correspondent au cours complet de 2004 ; 884 Rombaldi et 1886 Skandalis ont plusieurs volumes thématiques possibles. Les 1907–1910 et 3071–3077 FGN restent à identifier par tome, la mention agrégée ne prouvant pas un domaine par volume. 1911/1912 *Système D*, 2453 Lehning, les séries de tomes Attali 1918–1924, les références abrégées 164/160/420, les notices sans auteur ou agrégées 2521–2530, le doublon signalé 370, l'index 503 et les éditions incertaines restent hors du lot. Ces exclusions ne sont ni des suppressions ni des refus définitifs.

## Résultat quantifié

| Indicateur | 335 | 336, domaines seuls |
|---|---:|---:|
| Notices | 2 320 | 2 320 |
| Domaine renseigné | 2 066 | 2 217 |
| dont Mathématiques générales | 9 | 138 |
| Domaine NULL | 254 | 103 |
| Liens aux sources | 3 221 | 3 221 |
| Dépendances directes, avant l'autre lot | 76 | 76 |
| Couples accessibles, avant l'autre lot | 173 | 173 |

La couverture des sujets passe de 89,1 % à 95,6 %. 59,4 % des NULL du 335 sont renseignés, sans assimiler absence de domaine à généralité. Les 129 décisions généralistes et 22 autres valeurs figurent individuellement dans le CSV.

## Exécution et vérification

Utiliser PostgreSQL 17 depuis la racine dans une restauration isolée du [335](../dump/agregation-enriched-2320-335.dump). SHA-256 canonique du CSV : `83840db91724a2bfd1b29019e2bcab8b63a2ea157225a25c4f1b5b70365fdf4c`. L'aperçu annule sa transaction ; l'application et l'inverse sont atomiques. L'inverse vérifie les valeurs attendues et ne remet à NULL que les 151 sujets. Un conflit annule le lot entier. Aucun contrôle de la taille du graphe n'est imposé par ces entrées afin de permettre leur combinaison avec l'autre migration 336.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_335 -f sql/data/336_subjects_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_335 -f sql/data/336_subjects.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_335 -f scripts/tests/336_subjects.sql
# Pour annuler uniquement le lot de domaines :
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_335 -f sql/data/336_subjects_undo.sql
```

Le [pilote autonome](../scripts/bash/restore_336_subjects_test.sh) vérifie les 23 empreintes de base, l'aperçu sans écriture durable, les 151 sujets exacts, les 21 empreintes préservées, la comparaison de tous les autres champs des 2 320 notices, l'identité des invariants d'inventaire et de source, le graphe inchangé, quatre refus de changements conflictuels, puis l'annulation et le rejeu intégral. Voir le [journal](../logs/metadata/336_subjects_execution.md). Le dump 336 combiné sera testé et exporté séparément ; ne pas réappliquer cette migration sur ce dump.
