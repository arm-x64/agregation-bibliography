# Checkpoint 421 — éditions documentées des éditeurs français

Base : catalogue 420, commit final `aef5181312b7670edabeaaaaa8e30d8f33efd9ec`. Douze éditions renseignées exclusivement dans des champs NULL. Totaux **1 262 années, 615 éditions, 796 ISBN**.

Le filtre reproductible `scripts/review/screen_421_french.py` extrait 510 champs d’édition encore à examiner sans ISBN, chez Hermann, PUF, Masson, Ellipses, Vuibert et Dunod. Le résultat intégral est conservé dans `logs/metadata/421_french_candidates.txt`. Il constitue une liste de présélection, non une nouvelle preuve de manifestation.

## Décisions

- 2214 : référence DNR04, bibliographie intégrale originale audit072, David/Nour/Raffalli, Dunod 2004. Deuxième édition confirmée par ESTIN pour l’édition de 2004 et sa présentation ultérieure; référence académique ENS Rennes explicite. Aucun ISBN transféré.
- 2562 : Aubin, PUF tome 2, référence Rennes A32, année 1987 préservée. La notice nationale spécifique distingue le cours traduit de la première édition anglaise de 1979 et les exercices originaux. Libellé de traduction limitée au cours, aucun ordinal français.
- 2669 : Rennes D31 reproduit le titre, l’éditeur Vuibert et les neuf noms; le compte rendu Publimath identifie précisément la traduction et adaptation de la troisième édition allemande de 1992. Ce n’est pas une troisième édition française; 1998 reste la date existante.
- 2744 : Rennes H20 désigne précisément Hirsch/Lacombe, Masson, avec année 1997 déjà validée. La référence académique indique explicitement la première édition, dont l'identité est confirmée par l'institution et l’éditeur de la nouvelle présentation. Pas de transfert d’ISBN de 722.
- 611 et 2566 : l’agent principal a confirmé les deux notices PUF, ISBN existants respectivement 9782130392149 et 9782130474982, dans le catalogue national CiNii, qui porte explicitement la première édition.
- 797–799 et 2806–2808 : la notice CiNii BA04030765 contient expressément « 1re éd. » et les quatre tomes de la série Mascart/Stoka PUF, avec des exemplaires de chacun de ces tomes en bibliothèques universitaires. Les références originales du jury 2026 (ligne 300, tomes 2–4 et trois quantités) et Rennes H82–84 (trois références séparées) concordent exactement. On renseigne uniquement la mention d’édition de la série, pas l’année d’un tome d’après la date du groupe, ni un ISBN individualisé. Les réserves sur les identifiants historiques demeurent.

2207 Benzoni-Gavage reste à examiner : le BG10 de 2010 et les notices institutionnelles de cette publication n’explicitent pas la première édition, et une autre notice protégée (965) porte déjà une mention contradictoire de deuxième édition datée 2010. Aucun choix arbitraire, aucune modification de cette notice. Les titres non discriminés demeurent inchangés.

Les douze preuves individuelles sont conservées dans `data/review/date-edition-decisions-421.csv` et le registre de revue `data/review/date-edition-review-421.tsv`. Aucun changement de titre, auteur, année, ISBN, éditeur, volume, sujet, citation ou stock. La file conserve ses 3288 clés : 2660 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 525 ajouts cumulés. Aucun lien ni source altéré.

## Vérification

Aperçu, application, annulation et rejeu testés sur un cluster PostgreSQL 17.12 isolé dans /tmp; fixture négative ciblant la notice 611 et son ISBN existant. Les empreintes du CSV et de la file sont consignées dans `logs/metadata/421_queue_check.txt` et l’empreinte canonique dans `logs/metadata/421_generation.txt`. Aucun export ni publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/421_metadata_test.txt`, exit 0.
