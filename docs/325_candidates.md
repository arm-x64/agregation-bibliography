# Contrôle des dix libellés de la revue 325

[Dix fiches candidates](../data/review/ouvrages-candidats-325.csv) · [Revue du 29 décembre](325_differential_equations.md) · [Journal des contrôles](../logs/metadata/325_candidates.md)

La [révision étudiée](https://github.com/arm-x64/agregation-bibliography/tree/f56fb6fe8188a51cc9ff9bed09769e7503484c82) utilise le catalogue 324 pour la recherche. L’étape 325 ajoute seulement des dépendances. Les fiches restent en dehors du catalogue. Les titres abrégés de Zill et Wright (Z58) et de Pinsky (L6) demandent une confirmation. La notice 788 mentionne Aaron Strauss, tandis que L3 désigne Walter A. Strauss.

## Reproduire

Depuis la racine du dépôt, utiliser Python 3.10 ou plus récent avec les assertions activées. Choisir un chemin de sortie libre. Le générateur refuse d’écraser un fichier existant.

```bash
python3 -B scripts/review/build_325_candidates.py ouvrages-candidats-325.csv
python3 -B scripts/review/check_325_candidates.py ouvrages-candidats-325.csv
cmp ouvrages-candidats-325.csv data/review/ouvrages-candidats-325.csv
sha256sum ouvrages-candidats-325.csv
```

SHA-256 du CSV publié

`7023db22af59fa1c191b086e6d9a9da7cfe661a1c2220e2eece49bda736809e7`

Les commandes effectivement exécutées et leurs sorties figurent dans `logs/metadata/325_candidates.md`. Le script de contrôle est spécifique à l’archive vérifiée par son empreinte. Il lit les blocs COPY compressés de book_record, authors et book_author et reconstruit les crédits de public.book. Il reprend les expressions régulières de la requête du dépôt en Python avec adaptation des frontières de mots. Le résultat de 134 correspond au journal PostgreSQL du 29 décembre. Le script affiche aussi les noms et titres proches examinés manuellement. Il ne relance pas PostgreSQL.

## Lire les fiches

Le CSV emploie UTF-8 avec BOM et le point-virgule. Importer les deux colonnes ISBN comme texte pour conserver les zéros initiaux. Les ISBN-10 sont les équivalents calculés des ISBN-13 de l’imprimé, avec contrôle des deux clés. La recherche d’ISBN porte sur le champ isbn des 2 310 notices, après suppression des séparateurs. Certains ISBN manquent dans le catalogue. Le contrôle par noms et titres reste nécessaire.

Les dix libellés bruts, hors balisage de mise en forme, sont issus des nœuds enfants de Z49, Z54 et L1. Les fiches documentent chacune un imprimé possible. Aucune édition n’est spécifiée dans le diagramme. Les choix pour Z55, L2 et L3 suivent les éditions étudiées le 29 décembre. Les sept autres illustrent des éditions documentées. La colonne nature_annee distingue parution et copyright lorsqu’ils diffèrent.

La confiance porte sur l’identification de l’œuvre. Une confiance forte indique un titre et des auteurs concordants, après normalisation éventuelle. Une identification probable signale un titre incomplet avec des indices concordants. La mention « À confirmer » signale un titre trop général ou des crédits divergents. Les choix, variantes et sources sont consignés dans data/review/325_candidates.psv. Le générateur reprend cette recherche éditoriale sans accéder au réseau.
