# Checkpoint 427 — éditions et tirage exacts

Base : catalogue 426, commit final `dabd3ac2d282d601589eb4e2e4d596daa543f8ad`. La présélection française hors ISBN compte 430 champs, après exclusion des décisions individuelles antérieures. Le filtre et la liste sont conservés sans attribution automatique.

- 3125 : la référence Scribd originale, ligne 38, donne expressément Rouvière, titre complet, Cassini-Vuibert et 2003. La chronologie des éditions publiée par l'auteur, Publimath et la notice nationale finlandaise concordent pour la deuxième édition revue et augmentée de 2003. L'ISBN de 3053 n'est pas transféré.
- 3044 : la référence Lamboley originale, page 536, clé Nou06, porte le titre de Nourdin, Agrégation de mathématiques, épreuve orale, Dunod 2006. La référence Agreg-maths liée a le même titre général. La notice nationale de l'ouvrage de 2006 en 68 thèmes porte explicitement la deuxième édition (confirmation antérieure de 1956). Le titre de 2001 est distinct; ne pas transférer son ISBN ou celui de 1956.
- 2556 : Rennes A26 désigne précisément Arnaudiès/Fraysse, Algèbre bilinéaire et géométrie, Dunod. L'année 1990 déjà validée dans l'audit 091 relié aux deux notices 472 et 2556 correspond au tome 4 national exact. L'une des notices Sudoc donne explicitement troisième édition, l'autre confirme l'identité. Le code affecté à 472 est conservé sur cette seule notice.
- 2505 : titre Masson de Tauvel, 1995, et ISBN existant 9782225827334. Le lien original NewMegaMaths (ligne 128) identifie explicitement le livre de 1995 et le code ISBN10 correspondant, vérifié au checkpoint 380. Le champ 305 de la notice Sudoc exacte identifie le troisième tirage corrigé en 1995, distinct de la date de dépôt initiale 1992. Libellé de tirage uniquement, sans ordinal d'édition ni changement de l'année existante; aucun changement à la seconde édition distincte 1320.

Les notices 2447 Nourdin (titre ancien avec date 2006), 1325/2367 Toulouse (absence d'ordinal institutionnel), 2832/2833 Mutafian (tomes et années distincts sans ordinal), 2656 Deschamps et al. (année de programme non ordinal), 1605 David/Gosselet (supports), 2573 Barret/Benidir demeurent inchangées. Les pistes antérieures Gonnord/Tosel, Debeaumarché et Perrin n'ont reçu aucun nouveau témoignage indépendant suffisamment discriminant; conserver les réserves existantes. Les raisons et preuves sont conservées dans les deux tables de revue 427.

## Vérification

Quatre mentions d'édition ou de tirage exclusivement ajoutées dans des champs NULL. Totaux **1 265 années, 632 éditions, 796 ISBN**. La file conserve 3288 clés : 2640 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 545 ajouts cumulés. Aucun changement de titre, d’auteur, de sujet, de volume, de citation, de stock, d’ISBN, de date existante ou de dépendance. La cohorte complémentaire indépendante de 31 recherches nationales n'a fourni qu'une mention de tirage exacte, celle de 2505, sans nouveau champ 205.

Aperçu, application, annulation et rejeu testés sur un cluster PostgreSQL 17.12 isolé (port 55545). Empreintes du CSV et de la file dans `logs/metadata/427_queue_check.txt` et canonique dans `logs/metadata/427_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/427_metadata_test.txt`, exit 0.
