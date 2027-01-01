# 337 · Revue des 103 sujets résiduels et registre HOLD

Le [CSV des décisions](../data/review/domaines-337.csv) complète **39 sujets auparavant NULL**. Les **64 autres notices** font l'objet d'un [registre HOLD explicite](../data/review/domaines-337-hold.csv) : une ligne par notice, catégorie, motif, prochaine vérification, preuve externe lorsqu'elle est disponible, copie structurée des champs de citation en CSV d'import et localisation exacte de la ou des sources. Aucun livre ajouté, supprimé ou fusionné ; aucun champ autre que subject n'est modifié. Ce lot est indépendant du graphe 337.

## Méthode et périmètre

La projection 336 est identifiée par la source `072f8f277536a23bd1fa32ea6fcac5cca7165082` et le SHA-256 `c67d9e2e65ee8b33b403f65b9607c0c1be544bf91889a6515e2cb27a59df1fc4`. Le [script d'extraction des citations](../scripts/review/337_original_citations.py) retrouve toutes les références publiques `source_filename` et `row` de la projection et lit les données d'import correspondantes sous `data/csv`, y compris le rapport du jury 2026 à séparateur point-virgule. Les citations originales sont conservées sans correction. Les cas douteux sont rapprochés des sources éditoriales et institutionnelles au niveau de la matière ; l'identité d'une manifestation n'est pas déduite d'une simple édition proche.

Le [générateur de décisions](../scripts/review/subjects_337.py) exige exactement ce SHA-256, l'identité et la provenance des notices, et comporte une liste explicite de références par identifiant. Les 39 décisions sont toutes corroborées par une source externe au-delà de la citation d'import ; aucune classification par règle de mots-clés. Les 32 notices sélectionnées sans ISBN le demeurent. Le [générateur du registre HOLD](../scripts/review/337_holds.py) impose que les 39 décisions et les 64 HOLD forment la partition exhaustive des **103 notices initiales**.

## Dossiers enfin résolus

- **Francinou, Gianella, Nicolas** : cinq titres mentionnent explicitement la nouvelle édition (397, 400, 426, 427, 433). Les pages Cassini et leur [table de correspondance des anciennes et nouvelles séries](https://cassini.fr/img/compagnons/PLAN-FGN.pdf) prouvent leurs sujets respectifs. Par contraste, les tomes génériques 395, 3071–3077, 1907–1910 restent HOLD : la numérotation des anciennes séries par thème et de la nouvelle série continue ne désigne pas nécessairement les mêmes matières. L'HTML original d'Agregorio mentionne uniquement « Oraux X-ENS (les 7 tomes) » (ligne 40) ; les numéros des 3071–3077 proviennent de la décomposition du CSV et ne prouvent pas l'édition.
- **Volumes explicites** : 343 (Manuel de mathématiques t4, Debeaumarché) : algèbre/géométrie confirmées par l'éditeur ; 613 (Devanz–Elhodaïbi) : algèbre confirmée par le titre abrégé de l'éditeur et l'ISBN exact. 2442 (Guinin–Aubonnet–Joppin) : tome 2 Algèbre 2, année 1993 attestée par libraires, sans imposer leur ISBN/édition. 2453 Lehning/Jakubowicz : dérivation confirmée par l'ISBN exact du rapport du jury et de la bibliothèque de Liège ; leur discordance d'année reste sans correction. 710 Guinin : citation OCR originale « Algèbre-Géométrie MPSI — MP », corroborée par le titre et sommaire de l'ouvrage MP.
- **Œuvres combinées et divergences** : 758 Lascaux–Théodor, deux tomes d'analyse numérique matricielle attestés ensemble par le catalogue INRAE ; 1721 Ramis/Deschamps/Odoux, tomes 3 et 4 confirmés par rapport du jury/éditeur. L'attribution concerne la matière commune ou combinée des volumes, sans ventilation des exemplaires, fusion ou attribution d'ISBN. 653 Flory reste au contraire HOLD : ISBN associé au tome 1 Topologie dans le rapport du jury alors que la notice indique tome 2 Fonctions/Variables. Une vérification d'exemplaire précède toute correction.
- **Titres abrégés** : 242 Lax/Zalcman traite de méthodes d'analyse complexe, 561/562 Casti de modélisation et systèmes dynamiques malgré la graphie OCR « Realty » ; aucune correction du titre ou de l'année. 1058/1890 Perrin correspondent au titre et sous-titre d'un ouvrage sur nombres, arithmétique et géométrie ; 1065 Rittaud est bien un ouvrage de méthodes géométriques pour des applications, non un traité de mécanique céleste. 2077 Mercier, titre long attesté *Méthode des moindres carrés*, reçoit Optimisation; moindres carrés sans supposer la seule statistique ou le calcul numérique. 2078 Mercier reçoit Cryptographie, corroboré par Publimath.
- **Recueils de concours** : 1951/1953 Meunier (cotes IREM 03.5 MEU 18-2/18.2) et 1959/1962 (cotes 98-2/97) sont corroborés par leurs titres et sources externes. 1929 est l'annale mathématique interne B de 2013 (ISBN exact et les deux problèmes), pas une manifestation attribuée à un autre recueil. 2072 Freslon, 795 Mansuy/Randé, 645/2678 POX et 2805 Marcé/Deval-Guilly sont des recueils d'exercices de concours de mathématiques, et reçoivent le libellé exact Mathématiques générales du [336](336_subjects.md).
- **Autres domaines** : 631/2669 Ebbinghaus et coll. sont corroborés par l'original allemand et une recension française détaillée : systèmes de nombres et algèbres. 912 Selberherr et coll. est un volume d'actes 1993 (ISBN exact) de simulation de semi-conducteurs. 2802/2803 *Using MATLAB* (versions 5 et 6) et 2804 *Statistics Toolbox* sont confirmés par les manuels MathWorks disponibles sur des sites universitaires ; aucune année ou version additionnelle inférée.

## Registre résiduel

| Catégorie principale du HOLD | Notices |
|---|---:|
| Volume ou édition indéterminés | 27 |
| Titre tronqué | 10 |
| Identité d'auteur non établie | 4 |
| Œuvre indéterminée | 1 |
| Périodique, fascicule exact non établi | 2 |
| Doublon signalé | 1 |
| Nature documentaire (index) | 1 |
| Discordance bibliographique | 1 |
| Citation non livre à identifier | 5 |
| Citation collective, collection ou banque de ressources | 12 |
| Total | 64 |

Ces statuts ne sont pas des suppressions ou des refus définitifs. Certaines ressources (2525/2526) nomment déjà un thème mais pas une identité documentaire identifiable ; les collections d'annales 2521/2522/2524 ne sont pas des ouvrages individuellement déterminés. Le registre conserve ces nuances afin de séparer les futures corrections de métadonnées des décisions de domaine déjà corroborées. Aucun auteur, ISBN, titre complet, volume, date ou fusion n'est ajouté par cette migration.

## Résultat quantifié

| Indicateur | 336 | 337, domaines seuls |
|---|---:|---:|
| Notices | 2 320 | 2 320 |
| Domaine renseigné | 2 217 | 2 256 |
| dont Mathématiques générales | 138 | 148 |
| Domaine NULL | 103 | 64 |
| Liens aux sources | 3 221 | 3 221 |
| Dépendances directes, avant l'autre lot | 87 | 87 |
| Couples accessibles, avant l'autre lot | 209 | 209 |

La couverture passe de 95,6 % à 97,2 %. 37,9 % des sujets NULL du 336 sont renseignés. Les **64** autres restent NULL pour des motifs documentés, sans utiliser Mathématiques générales comme valeur de secours.

## Exécution et vérification

Utiliser PostgreSQL 17 depuis la racine dans une restauration isolée du [336](../dump/agregation-enriched-2320-336.dump). SHA-256 canonique du CSV des 39 décisions : `59c0df49ef06b658e1cd340af06fdc8a4c811d6de5caa3b37db4c5745b7ad88e`. L'aperçu annule sa transaction ; l'application et l'inverse sont atomiques. L'inverse vérifie les valeurs attendues et ne remet à NULL que les 39 sujets. Un conflit annule le lot entier. Aucun contrôle de la taille du graphe n'est imposé par ces entrées afin de permettre leur combinaison avec l'autre migration 337.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_336 -f sql/data/337_subjects_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_336 -f sql/data/337_subjects.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_336 -f scripts/tests/337_subjects.sql
# Pour annuler uniquement le lot de domaines :
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_336 -f sql/data/337_subjects_undo.sql
```

Le [pilote autonome](../scripts/bash/restore_337_subjects_test.sh) vérifie les 23 empreintes de base, l'aperçu sans écriture durable, les 39 sujets exacts et l'égalité des deux ensembles de 64 IDs encore NULL avec le registre HOLD (dans les deux sens), les 21 empreintes préservées, la comparaison de tous les autres champs des 2 320 notices, l'identité des invariants d'inventaire et de source, le graphe inchangé, quatre refus de changements conflictuels, puis annulation et rejeu intégral. Voir le [journal](../logs/metadata/337_subjects_execution.md). Le dump 337 combiné sera testé et exporté séparément ; ne pas réappliquer cette migration sur ce dump.
