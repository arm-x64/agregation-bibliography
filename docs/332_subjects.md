# 332 · Troisième lot de classement des domaines

Le [CSV des décisions](../data/review/domaines-332.csv) complète 347 domaines auparavant NULL, conformément à la [nomenclature 328](328_subjects.md) et à la méthode du [lot 331](331_subjects.md). Aucun livre ajouté, supprimé ou fusionné. Cette migration constitue la partie « domaines » du checkpoint 332 ; elle ne touche pas au graphe.

## Périmètre et preuve

Les titres, sous-titres et volumes déjà enregistrés dans le catalogue 331 ont été examinés individuellement (liste explicite d'identifiants, pas d'import par mots-clés). La projection JSON 331 utilisée pour la revue était identique sur les deux domaines publics et en staging : SHA-256 `282a4e6a6886103aa25881895c5011c56724c462e5ba71585369a929614198fb`. Le [générateur](../scripts/review/subjects_332.py) exige exactement ce fichier, ce numéro de version et les 1 572 domaines NULL. Le SQL contrôle ensuite chaque identité directement dans la restauration PostgreSQL du dump 331, ainsi que la présence d'au moins un lien de provenance `book_source`.

Cette revue se distingue du lot précédent par l'inclusion prudente de 273 notices sans ISBN. Leur titre et leur auteur explicitement enregistrés permettent d'attester le **domaine**, même lorsque le tirage n'est pas résolu. Ni ISBN, ni année, ni édition ne sont déduits, ajoutés ou corrigés ; les notices de même titre restent distinctes. Les titres vagues ou purement métaphoriques, l'index isolé, les doublons signalés et les mentions dont le domaine ne peut être distingué ont été exclus de ce lot. Les classifications générales « Algèbre » et « Analyse » ne sont employées que lorsque le titre ou le volume les nomme directement, sans prétendre couvrir une spécialité non attestée. Un volume thématique prévaut sur le titre générique de la série, comme les tomes « Fonctions numériques » et « Suites et séries numériques » des exercices d'Andler, Bloch et Mailliard.

Exemples précis : 33 et 399 reçoivent `Algèbre; anneaux`, tandis que 268 nomme aussi les modules dans son titre ; 521 (corps non commutatifs) reste au libellé général `Algèbre`, sans supposer la commutativité. 532 et 533 désignent explicitement les fonctions d'une variable réelle. 478 et 479 nomment les EDO, 480 les EDP. Les volumes consacrés à la topologie (531, 643, 767) ne sont pas classés comme une série de mathématiques générale.

Les extensions précises de la nomenclature sont motivées par un titre explicite : analyse de Fourier, calcul différentiel/intégral, théorie des groupes, théorie des corps, géométries algébrique/projective, topologie différentielle, graphes, mathématiques discrètes, logique et cryptographie. Les formes françaises et les libellés historiques cohérents d'informatique sont conservés ; aucune valeur existante n'est normalisée automatiquement.

### Nouvelles cibles du graphe

Les références relevées par la revue parallèle du graphe permettent de préciser trois décisions :

- 738 et 102, *Un bref aperçu de la géométrie projective*, Benoît Kloeckner : `Géométrie projective`. Le [manuscrit de l'auteur](https://perso.math.u-pem.fr/kloeckner.benoit/cours/Livre-geoproj2009.pdf#page=7) et l'édition de 2012 (738, ISBN 9782916352206) sont distincts. Pour 102, la manifestation n'est pas établie ; la note de catalogue est préservée.
- 3115, *Topology from the Differentiable Viewpoint*, John W. Milnor : `Topologie différentielle`. L'[éditeur Princeton](https://press.princeton.edu/books/paperback/9780691048338/topology-from-the-differentiable-viewpoint) identifie l'édition de 1997, ISBN 9780691048338. L'intitulé de domaine ne présume pas d'autres prérequis.

Il ne s'agit pas d'une vérification bibliographique externe systématique de toutes les éditions.

| Indicateur | 331 | 332, domaines |
|---|---:|---:|
| Notices | 2 320 | 2 320 |
| Domaine renseigné | 748 | 1 095 |
| Domaine NULL | 1 572 | 1 225 |
| Liens aux sources | 3 221 | 3 221 |
| Dépendances directes, avant l'autre lot | 38 | 38 |
| Couples accessibles, avant l'autre lot | 90 | 90 |

La couverture des domaines passe de 32,2 % à 47,2 %. Le lot retire 22,1 % des valeurs NULL du 331.

## Exécution et vérification

Utiliser PostgreSQL 17 depuis la racine dans une restauration isolée du [331](../dump/agregation-enriched-2320-331.dump). Le SHA-256 canonique du CSV des décisions est `b389d43a4e59fd1bfb80e5b800e7f8373ed5ab618fb461e70553d6ff1dae9de0`. L'aperçu annule sa transaction ; l'application et l'inverse sont atomiques. L'inverse vérifie les valeurs attendues et ne remet à NULL que les 347 sujets. Un conflit annule le lot entier. Aucun contrôle de la taille du graphe n'est imposé par ces entrées afin de permettre leur combinaison avec l'autre migration 332.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_331 -f sql/data/332_subjects_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_331 -f sql/data/332_subjects.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_331 -f scripts/tests/332_subjects.sql
# Pour annuler uniquement le lot de domaines :
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_331 -f sql/data/332_subjects_undo.sql
```

Le [pilote autonome](../scripts/bash/restore_332_subjects_test.sh) vérifie les 23 empreintes de base, l'aperçu sans écriture durable, les 347 sujets exacts, les 21 empreintes préservées, la comparaison de tous les autres champs des 2 320 notices, l'identité des invariants d'inventaire et de source, le graphe inchangé, quatre refus de changements conflictuels, puis l'annulation et le rejeu intégral. Voir le [journal](../logs/metadata/332_subjects_execution.md). Le dump 332 combiné sera testé et exporté séparément ; ne pas réappliquer cette migration sur ce dump.
