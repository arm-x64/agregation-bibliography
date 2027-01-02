# 390 — éditions exactes et bibliographies datées

Base checkpoint 389 vérifié, 795 ISBN, 1 119 années, 411 mentions d’édition, 2 320 notices, 3 221 citations, 107 dépendances (267 couples accessibles). Aucun ISBN ni autre champ existant modifié.

## Recherche

Le script `scripts/review/screen_390_editions.py` a recensé 499 champs édition A_REVOIR avec ISBN connu : 188 notices déjà interrogées, 311 non interrogées. Les résultats anciens ont été relus sans répétition des requêtes. Les 100 nouvelles requêtes catalogue Sudoc sur ISBN précis (IDs 272 à 1328) ont produit six erreurs HTTP (une 404, cinq 503), conservées sans contournement. Trois recherches complémentaires d’éditeurs ont été réalisées; les sorties publiques sont filtrées pour exclure scripts frontend et coordonnées, les résultats bruts demeurent locaux. L'édition exacte 920 Tenenbaum a été confirmée par le Sudoc, la SMF et une bibliographie de l'auteur : deuxième édition revue, mise à jour et augmentée, 1995. Les autres mentions de tirage ou qualifiants bracketés, ambigus ou discordants, n'ont pas été ajoutés. Le résultat ne signifie pas que les 311 pistes étaient épuisées : 211 autres ISBN demeurent à interroger, en plus des vérifications complémentaires.

Le second axe examine les sources originales et les manifestations datées, y compris les notices sans ISBN. Le PDF Dog cité page physique 25 (imprimée 24) a été comparé aux autorités éditoriales et nationales. Il confirme Nathanson 1996 première édition, Gourdon Analyse 2008 deuxième, Risler/Boyer 2006, Szpirglas Pearson 2009 première, Serre PUF 1995 quatrième. Les dates 2008/2009 de Gourdon Algèbre et 2007/2008 de Francinou/Gianella/Nicolas Algèbre 1 restent indéterminées, bien que l'édition deuxième soit attestée; la citation Dog est explicitement Algèbre 1, non Algèbre 3 comme une ancienne raison de réserve ISBN (conservée à titre historique). Le volume RMS ne révèle pas son numéro précis. Les notices Courant/Hilbert des deux sources historiques ont une première édition anglaise attestée, avec années précédemment établies 1953 et 1962; aucune attribution ISBN d'une réimpression. Le Prasolov 2004 et le Serre 1995 de notices distinctes reçoivent uniquement l'ordinal corroboré. La preuve d’une édition bibliographique ne constitue pas un indice de support précis ni de tirage; aucun ISBN n'est transféré entre notices.

## Résultat

| Champ | Avant | Ajout | Après |
|---|---:|---:|---:|
| ISBN renseignés | 795 | 0 | 795 |
| Années renseignées | 1 119 | 5 | 1 124 |
| Éditions renseignées | 411 | 13 | 424 |

14 notices changées, 18 valeurs ajoutées. CSV `data/review/editions-390.csv`, empreinte canonique `b34c2ba0a97e8be3b2ff3dcba9f86f97b9bc646e0a5be036d57497515e72d282`. Les preuves individuelles et réserves spécifiques figurent dans `date-edition-decisions-390.csv`. File durable préservant ses 3 288 clés : 3 012 A_REVOIR, 43 HOLD_DATE, 37 HOLD_EDITION, 115 AJOUT_386, 15 AJOUT_387, 38 AJOUT_388, 10 AJOUT_389, 18 AJOUT_390. Les résultats négatifs non conclusifs ne sont pas déclarés définitivement épuisés; le journal mémorise les IDs interrogés afin d'éviter une répétition.

## Validation

Le script `scripts/bash/restore_390_metadata_test.sh` restaure l'archive publiée 389 dans un cluster isolé PostgreSQL17.12. Contrôle du CSV et des identités, aperçu puis application, six refus attendus (identité/éditeur/ISBN modifiés, annulation prématurée, application répétée, valeur modifiée), annulation et réapplication, comparaison de tous champs non modifiés, 21 empreintes protégées et 23 empreintes identiques à l’annulation, validation du graphe et des compteurs. Journal `logs/metadata/390_metadata_execution.md`. Aucune écriture distante ou publique par l'agent; intégration et vérification de l'entrée utilisateur par le parent.
