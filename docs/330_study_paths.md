# 330 · De Zill aux caractéristiques et à la corde vibrante

Le [dump 330](../README.md#restore-the-enriched-catalogue) contient déjà les 38 liens. Ne pas réappliquer cette migration. Pour la rejouer, partir du [dump 329](catalogue_guide.md#restore-step-329) qui contient 2 320 notices et 32 liens. Les six liens ajoutés intègrent les [quatre imprimés du 329](329_candidates.md). Les [parcours du 327](327_study_paths.md) restent utilisables indépendamment.

## Choisir un parcours

Une flèche va de la préparation vers le livre étudié. Dans le [manifeste SQL](../sql/data/330_dependencies.inc), la cible vient en premier. **Essentiel** qualifie la compétence au passage indiqué. Le choix du manuel est éditorial. Les flèches [Z59 et L5](325_differential_equations.md) du diagramme relient des disciplines et ne désignent aucune édition.

| Lecture | Nature | Vérification possible avant le passage |
| --- | --- | --- |
| 1693 Rombaldi → 3212 Zill | Essentiel | Au § 2.3, pour $y'+py=q$, retrouver $(e^P y)'=e^P q$ lorsque $P'=p$. Il faut aussi savoir prendre des primitives. |
| 3211 Anton et Rorres → 3212 Zill | Recommandé | Avant le § 8.2, trouver une base propre dans le cas diagonalisable et en déduire les solutions $e^{\lambda t}v$ de $Y'=AY$. Les EDO scalaires du chapitre 2 peuvent se lire avant ce rappel. |
| 1096 Marco et al. → 3213 Myint-U et Debnath | Essentiel | Au chapitre 2, dériver $u(x(t),t)$ et choisir $x'=a$ pour ramener $u_t+a u_x=0$ à la constance le long d’une caractéristique. |
| 3212 Zill → 3213 Myint-U et Debnath | Essentiel | Au chapitre 7, poser $u=XT$ dans $u_t=u_{xx}$ et résoudre $T'=-\lambda T$ et $X''+\lambda X=0$ pour $\lambda>0$. |
| 1096 Marco et al. → 3214 Pinsky | Essentiel | Au § 2.4, vérifier par deux dérivations que $F(x-ct)+G(x+ct)$ satisfait $u_{tt}=c^2u_{xx}$ pour $F,G$ de classe $C^2$. |
| 3212 Zill → 3214 Pinsky | Essentiel | Au même paragraphe, pour une corde fixée en 0 et $L$, retrouver les modes $\sin(n\pi x/L)$ et les pulsations $cn\pi/L$ en séparant les variables. |

**Parcours courts.** Pour travailler les EDP, combiner le calcul différentiel de [Marco et al., VI](https://publimath.fr/m1u09009/) avec les EDO de Zill (§ 2.3 et 4.3). Choisir ensuite les caractéristiques chez Myint-U et Debnath ou la corde chez Pinsky. Pour les seuls mouvements progressifs sur la droite, la vérification par dérivation suffit. Les EDO du second ordre servent à construire les modes de la corde bornée. Aucun des deux livres d’EDP ne conditionne l’autre.

**Substitutions.** Pour les systèmes, [Strang 3205, § 6.1–6.2](https://math.mit.edu/~gs/linearalgebra/ila5/linearalgebra5_TOC.pdf#page=2) ou Lay et al. 3206, § 5.1–5.3, remplacent Anton et Rorres. Pour les EDO, Boyce et DiPrima 3207, § 2.1, 3.1 et 3.3, ou [Nagle et al. 3208, § 2.3 et 4.2–4.3](https://www.pearson.com/en-us/subject-catalog/p/fundamentals-of-differential-equations/P200000006302/9780321977069), préparent aux mêmes calculs. Voir les [éditions et parcours vers Farlow et Strauss](327_study_paths.md). Ces substitutions restent dans la documentation car les vues additionnent tous les prérequis, recommandations comprises. La présence indirecte d’Anton dans les deux parcours d’EDP ne rend pas obligatoire un cours d’algèbre linéaire.

## Éditions et portée des sources vérifiées le 31 décembre 2026

- **3211 · Z50 · 9781118434413.** [Anton et Rorres, *Elementary Linear Algebra: Applications Version*, Wiley, 11e, 2014](https://opaclibrary.uol.edu.pk/cgi-bin/koha/opac-detail.pl?biblionumber=28801). La [préface](https://www.oreilly.com/library/view/elementary-linear-algebra/9781118434413/preface.xhtml) permet une entrée sans calcul différentiel. Le [sommaire](https://www.oreilly.com/library/view/elementary-linear-algebra/9781118434413/navigation.xhtml) place les couples propres et la diagonalisation aux § 5.1–5.2, avant les EDO du § 5.4. Aucune arête entrante ajoutée.
- **3212 · Z58 · 9781111827069.** [Zill, Wright et Cullen, *Differential Equations with Boundary-Value Problems*, Brooks/Cole, 8e, © 2013](https://ci.nii.ac.jp/ncid/BB14007927). Le [programme de SUNY Old Westbury, p. 2](https://www.oldwestbury.edu/sites/default/files/legacy/documents/MathCIS/syllabus/ma4360-differential-equations.pdf#page=2) associe cet ISBN aux § 2.3, 4.3 et 8.2. Les trois crédits sont conservés. [Rombaldi 1693](https://publimath.fr/mcs04004/) sert ici pour la dérivation réelle.
- **3213 · L4 · 9780817643935.** [Myint-U et Debnath, *Linear Partial Differential Equations for Scientists and Engineers*, Birkhäuser, 4e](https://link.springer.com/book/10.1007/978-0-8176-4560-1), relié 2006, © 2007. Voir le [chapitre 2](https://link.springer.com/chapter/10.1007/978-0-8176-4560-1_2) et le [chapitre 7](https://link.springer.com/chapter/10.1007/978-0-8176-4560-1_7). Le [cours 18.303 du MIT](https://ocw.mit.edu/courses/18-303-linear-partial-differential-equations-fall-2006/pages/syllabus/) propose cette édition et demande les équations différentielles. Il juge les variables complexes utiles. Les deux exemples retenus se traitent en réel.
- **3214 · L6 · 9780821868898.** [Pinsky, *Partial Differential Equations and Boundary-Value Problems with Applications*, AMS, 2011](https://ci.nii.ac.jp/ncid/BB07129527). Le [verso](https://www.math.stonybrook.edu/~mmovshev/mat341-fall18/Partial_Differential_Equations.pdf#page=5) identifie la reprise de la 3e édition, © 1998, Waveland 2003. La [préface, p. v–vii](https://www.math.stonybrook.edu/~mmovshev/mat341-fall18/Partial_Differential_Equations.pdf#page=7) suppose le calcul jusqu’aux EDO, rappelle ces dernières en annexe et présente les deux méthodes du § 2.4. Après le chapitre 2, on peut passer au chapitre 5 sans les chapitres 3 et 4. **Le titre complet de L6 reste indéterminé.** Le [titre de 1984, ISBN 0070501173](https://obnb.uk/p10030069-introduction-to-partial-differential-equations-with-applications), reste possible. Les deux liens concernent seulement l’imprimé AMS choisi. La notice, sa réserve et la ligne source restent intactes.

## Exécuter ou annuler

Depuis la racine, sur une [restauration vérifiée du 329](catalogue_guide.md#restore-step-329), utiliser PostgreSQL 17, psql, sha256sum et un rôle autorisé à créer des tables temporaires, à verrouiller les tables du manifeste 329 et à écrire dans `dependency`.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_329 -f sql/data/330_study_paths_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_329 -f sql/data/330_study_paths.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_329 -f scripts/tests/330_dependency_cycles.sql -f sql/10_validate_database.sql
```

L’aperçu annule sa transaction. [L’application](../sql/data/330_apply.inc) vérifie les CSV 325 et 329, les données importées du 329, les deux ouvrages d’analyse, le nombre de notices, le déclencheur et les [32 décisions antérieures](../sql/data/330_prior.inc). Le contrôle 329 refuse tout lien déjà présent sur les quatre notices, y compris lors d’une seconde application.

Pour revenir au 329 avant toute annulation du 329, utiliser la commande suivante.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_329 -f sql/data/330_study_paths_undo.sql
```

[L’annulation](../sql/data/330_study_paths_undo.sql) retire uniquement les six lignes exactes. Si un type ou une note a changé, ou si une ligne manque, la transaction entière échoue. Une ligne recréée à l’identique reste indiscernable de l’originale.

## Reproduire les tests

Avec Bash, les outils GNU, la locale C.utf8, un compte non privilégié, un répertoire neuf et le port local 55450 libre, lancer le [pilote](../scripts/bash/restore_330_test.sh).

```bash
bash scripts/bash/restore_330_test.sh /usr/lib/postgresql/17/bin ../test330
```

Le [test combiné](../scripts/tests/330_dependency_cycles.sql) vérifie les 38 liens directs (19 essentiels et 19 recommandés), les 90 couples accessibles (80 + 2 + 4 + 4), la profondeur maximale de 6, l’ordre de lecture et les cycles par insertion et modification. Le pilote compare les 22 empreintes hors graphe, les 23 après annulation et les 23 après rejeu. Les essais de modification ultérieure utilisent des bases séparées. Voir le [journal](../logs/metadata/330_execution.md).
