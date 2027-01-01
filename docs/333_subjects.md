# 333 · Quatrième lot de classement des domaines

Le [CSV des décisions](../data/review/domaines-333.csv) complète 713 domaines auparavant NULL, conformément à la [nomenclature 328](328_subjects.md) et à la méthode du [lot 332](332_subjects.md). Aucun livre ajouté, supprimé ou fusionné. Cette migration constitue la partie « domaines » du checkpoint 333 et ne touche pas au graphe.

## Périmètre et preuve

Les titres, sous-titres et volumes du catalogue 332 ont été revus individuellement, avec une liste explicite d'identifiants, pas d'attribution automatique par mots-clés. La projection JSON utilisée est celle du checkpoint 332, source `941551505239552c64109b525d2f25d7ed5d46d8`, SHA-256 `200c49da2e54359f488dc7f859582a82fb2295c9bd1a15e1be23fe740ecca7af` (même projection vérifiée en staging et sur les deux domaines publics). Le [générateur](../scripts/review/subjects_333.py) exige exactement ce fichier, ce numéro de version et les 1 225 domaines NULL. Le SQL contrôle ensuite chaque identité directement dans la restauration PostgreSQL du dump 332, ainsi que l'existence d'au moins un lien de provenance `book_source`.

Les 543 notices sans ISBN sont modifiées uniquement lorsque le contenu thématique est attesté par un titre ou volume suffisamment explicite et un crédit d'auteur déjà enregistré. Le domaine reste indépendant de la manifestation quand la matière est identique ; ni l'ISBN, ni l'année, ni le numéro d'édition ne sont déduits, ajoutés ou corrigés. Les notices de même titre restent distinctes. Les titres vagues ou métaphoriques, l'index isolé, les doublons signalés, les notices sans auteur et les titres raccourcis dont le sens n'est pas suffisamment établi ont été laissés hors de ce lot (p. ex. 370, 503, 653, 758, 160, 306 et 2066).

Les 98 nouvelles valeurs « Algèbre » et 144 « Analyse » correspondent aux titres/volumes qui annoncent explicitement ces disciplines, ou à des intitulés mathématiques non ambigus à ce niveau de généralité (anneaux/corps/groupes et formes quadratiques pour l'algèbre). Par exemple :

- Monier 816–822, Ramis/Deschamps/Odoux 858–865, 2389–2396 et 2853–2860 : le volume thématique prévaut sur le titre générique de la série. Les volumes topologie et analyse possèdent un libellé combiné et les volumes « Séries et équations différentielles » restent au domaine Analyse; équations différentielles, sans inférer EDO ou EDP.
- 131 et 848 : le titre *Polynomials* justifie Algèbre; polynômes, pas Algèbre linéaire. 3095/3096 nomment expressément l'algèbre commutative. 2604/2605 annoncent l'algèbre linéaire, tandis que *Matrix computations* 688 permet Algèbre linéaire; calcul matriciel.
- 3067 nomme les séries trigonométriques, pas littéralement Fourier. 1054 (« Séries, intégrales et probabilités ») reçoit Analyse; probabilités, sans supposer la théorie de la mesure. Les titres simplement statistiques 810/877/967/3182 reçoivent Statistique plutôt que Statistique mathématique.
- Les termes précis introduits ou réutilisés pour des matières explicitement nommées (théorie des ensembles, polynômes, algèbre commutative, topologie algébrique, contrôle optimal, programmation fonctionnelle, géométrie algorithmique) ne préjugent pas de la couverture détaillée des programmes. Les libellés historiques cohérents d'informatique sont conservés ; aucune valeur existante n'est normalisée automatiquement.

### Nouvelles cibles du graphe

La revue parallèle du graphe a apporté des références documentaires à trois titres dont le domaine est explicite :

- 898, Jacques Sakarovitch, *Éléments de théorie des automates*, Vuibert 2003, ISBN 9782711748075 : Informatique > Langages formels et automates ([catalogue universitaire de Chlef](https://bu.univ-chlef.dz/index.php/index.php?id=3663&lvl=notice_display&main=)).
- 1550, Thomas H. Cormen et coll., *Algorithmique*, troisième édition, Dunod 2010, ISBN 9782100545261 : Informatique > Algorithmique ([catalogue BnF](https://catalogue.bnf.fr/ark:/12148/cb42363501z), [éditeur](https://www.hachette.fr/livre/algorithmique-3eme-edition-cours-avec-957-exercices-et-158-problemes-9782100545261/)).
- 1074, Richard P. Stanley, *Enumerative combinatorics*, volume I, 1986, ISBN 9780534065461 : Combinatoire ([bibliothèque du CIRM](https://bibli.cirm-math.fr/Record.htm?idlist=53&record=19296106124910143889)).

Il ne s'agit pas d'une vérification bibliographique externe systématique de toutes les éditions.

## Résultat quantifié

Les catégories ci-dessous sont regroupées par le premier domaine du libellé proposé ; on ne compte donc chaque notice qu'une fois. Les libellés exacts et les justifications figurent dans le CSV.

| Famille principale | Notices ajoutées |
|---|---:|
| Algèbre, groupes, théorie des ensembles et des nombres | 226 |
| Géométrie | 65 |
| Analyse (générale, réelle, complexe, fonctionnelle, numérique et Fourier) | 247 |
| Mesure et intégration | 17 |
| Calcul différentiel et intégral | 18 |
| Équations différentielles et EDP | 17 |
| Topologie | 27 |
| Probabilités et statistique | 57 |
| Combinatoire et mathématiques discrètes | 6 |
| Informatique | 21 |
| Logique | 6 |
| Cryptographie | 4 |
| Optimisation | 2 |
| Total | 713 |

| Indicateur | 332 | 333, domaines |
|---|---:|---:|
| Notices | 2 320 | 2 320 |
| Domaine renseigné | 1 095 | 1 808 |
| Domaine NULL | 1 225 | 512 |
| Liens aux sources | 3 221 | 3 221 |
| Dépendances directes, avant l'autre lot | 46 | 46 |
| Couples accessibles, avant l'autre lot | 104 | 104 |

La couverture des domaines passe de 47,2 % à 77,9 %. Le lot retire 58,2 % des valeurs NULL du 332.

## Exécution et vérification

Utiliser PostgreSQL 17 depuis la racine dans une restauration isolée du [332](../dump/agregation-enriched-2320-332.dump). Le SHA-256 canonique du CSV des décisions est `2a537c8cb6fc000d6a960195db88f46a82c86ff2af18597d76e6d5ecb495f289`. L'aperçu annule sa transaction ; l'application et l'inverse sont atomiques. L'inverse vérifie les valeurs attendues et ne remet à NULL que les 713 sujets. Un conflit annule le lot entier. Aucun contrôle de la taille du graphe n'est imposé par ces entrées afin de permettre leur combinaison avec l'autre migration 333.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_332 -f sql/data/333_subjects_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_332 -f sql/data/333_subjects.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_332 -f scripts/tests/333_subjects.sql
# Pour annuler uniquement le lot de domaines :
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_332 -f sql/data/333_subjects_undo.sql
```

Le [pilote autonome](../scripts/bash/restore_333_subjects_test.sh) vérifie les 23 empreintes de base, l'aperçu sans écriture durable, les 713 sujets exacts, les 21 empreintes préservées, la comparaison de tous les autres champs des 2 320 notices, l'identité des invariants d'inventaire et de source, le graphe inchangé, quatre refus de changements conflictuels, puis l'annulation et le rejeu intégral. Voir le [journal](../logs/metadata/333_subjects_execution.md). Le dump 333 combiné sera testé et exporté séparément ; ne pas réappliquer cette migration sur ce dump.
