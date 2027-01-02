# Checkpoint 394 — années et mentions d’édition

Base 393 : 2 320 notices, 3 221 citations, 107 dépendances, 795 ISBN, 1 157 années et 443 éditions. Ce lot ne modifie que les années et mentions d'édition jusque-là NULL. Aucun ISBN n'est transféré entre notices; aucune fusion, correction de titre, provenance, volume, auteur, éditeur ou stock.

## Revue lexicale et bibliographique

Le script `scripts/review/screen_394_years.py` rapproche les 138 contextes lexicaux du checkpoint 393 avec sa file durable : 11 déjà traités par 393, 7 identifiants ou nombres hors plage d'année, 120 années actives. Un nombre à quatre chiffres dans une réserve ISBN n'est jamais utilisé seul comme date. Le fichier `logs/metadata/394_lexical_screen.txt` conserve le résultat intégral de l'écran. Une sélection de pistes a été vérifiée auprès d'éditeurs, de bibliographies professionnelles, de catalogues institutionnels et de citations originales, avec recherche d'éditions concurrentes; les autres restent actives, pas réputées intégralement vérifiées.

- 85 Goblot, *Thèmes de géométrie*, Masson 1998 : revue APMEP et catalogue universitaire.
- 114 Marco, volume Analyse L3 distinct des deux autres volumes, Pearson 2009 : Publimath, USTO et Biskra.
- 332 Dufetel, Analyse CAPES externe/agrégation interne : titre discriminant et dépôt légal 2011; BBA et Institut français.
- 1543 Risler/Boyer, titre complet et deux auteurs dans la citation Dadoun, Dunod 2006 : Hachette, Témouchent et année bibliographique ScholarVox, sans choisir le support.
- 2018 Ladegaillerie, *Géométrie pour le CAPES de mathématiques*, Ellipses 2002; Nouméa cite précisément ce titre et l'éditeur, distinct du volume d'exercices.
- 2353 Marco, *Mathématiques L2*, Pearson 2007 : Publimath et catalogue de Strasbourg.

La revue complémentaire des rapports de jury 2004–2006 et des sources institutionnelles a corroboré les titres de Dumas (61, 1999), Calais (264, 2006), Gonnord/Tosel (1229 et 1757, 1998; Naereen nomme les deux auteurs et le calcul différentiel), Madère (1266, 1998), Lassaigne/Rougemont (1859, 1993, titre et sous-titre complets). Les anciens rapports sont des preuves bibliographiques, non des certifications du stock actuel. Pour Sipser 2892, l’archive de Rennes indique Thomson C.T. et est antérieure à 2007; les bibliographies universitaires MIT et Delft précisent la deuxième édition, distincte de l'ancienne PWS et de la troisième Cengage. La date de publication reste réservée, 2005/2006 et formats distincts.

Réserves : les notices 130 et 2290 Peyré restent sans année, car la référence originale [Pey08] du 1623 contredit 2004; aucun témoin n'établit que 2008 était un tirage ordinaire de l'édition 2004 ou une erreur. La notice 172 ne fournit que Teytaud comme auteur dans le texte original, sans roster complet; pas de date ajoutée. Dym/McKean 63 et 2668 : original Academic Press 1972 et édition 1985. Naudin/Quitté 388 : 1992 et listing 1997 à clarifier. Roudier 2016, Gozard 91, Hé(r)on 379 et les autres titres à plusieurs éditions demeurent incertains; 1719 conserve son conflit d'imprimeur. Aucune valeur n'est déduite du nombre lexical ou d'une autre notice. Les dates 393 existantes restent intactes.

## Reproductibilité et validation

13 notices modifiées, 12 années et une mention, zéro ISBN changé. Total 1 169 années, 444 éditions, 795 ISBN. La file conserve les 3 288 clés champ/notice : 2 922 A_REVOIR, 60 HOLD_DATE, 45 HOLD_EDITION et 261 champs ajoutés cumulativement (13 dans 394).

Les preuves exactes sont dans `data/review/date-edition-decisions-394.csv`. Construction par `scripts/review/build_metadata_394.py` et `scripts/review/build_394_sql_tests.py`, canonical SHA-256 9074840e5561d820293289aadf5845f3a2dabba1166a9982a505d8518ca74ea8, file SHA-256 7ae94e2c382aee32aa835174bd62c246dad8fa964038288fdd9169e8c25ddad1. SQL réversible, comparaison exacte incluant les NULL, ISBN jamais modifié. Rejeu PostgreSQL 17.12 avec prévisualisation, refus attendus, annulation et restauration des empreintes : voir le [journal](../logs/metadata/394_metadata_execution.md) pour les résultats effectivement exécutés. Aucun push, aucune intervention sur la base de production dans cette préparation.
