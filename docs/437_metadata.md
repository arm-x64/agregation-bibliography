# Checkpoint 437 — éditions documentées

Base : catalogue 436, commit final `abc0af70eaf843e2d471189e9c93dcfe524fa359`. Le criblage distinct `screen_437_dated.py` conserve 201 notices sans ISBN, année renseignée et édition à revoir, en excluant les revues individuelles précédentes.

- 2581, 2582 : Marcel Berger, titres individuels des volumes III et IV, Rennes A51/A52, Cédic/Nathan. CIRM, Publimath, CiNii et bibliographie de l'auteur établissent le texte français original, les traductions et la révision ultérieure en deux tomes. Aucun numéro d'édition ni transfert de volume ou d'ISBN.
- 2925 : Winskel, titre exact original Rennes et MIT. Le catalogue MIT et l'Academia Europaea documentent le texte anglais et les traductions italienne et chinoise ultérieures. Qualificatif de langue originale, pas de choix de reliure ni de tirage.
- 28, 831 : Bollobás/Riordan et Norris. Cambridge documente explicitement la première publication des œuvres en 2006 et 1997; versions ultérieures numérique et, pour Norris, brochée 1998. Les citations originales sont vérifiées; le libellé porte seulement sur l'édition originale, pas sur le support, le tirage ni un ordinal. Les années existantes restent intactes.
- 150 : Rudin, Analyse fonctionnelle; BnF et UGA documentent la traduction française de l'anglais, sans choix de l'ordinal original dans la citation générique.
- 1304 : Rényi, Calcul des probabilités, Lyon, titre et auteur exacts. Catalogue institutionnel et bibliographie historique identifient la traduction française de l'allemand.
- 1821 : Aho/Hopcroft/Ullman, Structures de données et algorithmes, référence Naereen; les bibliographies universitaires identifient la traduction française de l'anglais.
- 1811 : Chabert, Histoire d'algorithmes, références Naereen concordantes; bibliographie de l'auteur, Springer et Publimath distinguent le texte français et sa traduction.
- 146 : Rousseau, Mathématiques et technologies, référence originale raccourcie dont l'identité a déjà été établie; biographie universitaire de l'autrice et Springer identifient original français et traduction anglaise.
- 38 : Cartan, Théorie des fonctions analytiques d'une ou plusieurs variables complexes; référence originale distinctive, bibliographie historique et catalogue universitaire distinguent l'ouvrage français et sa traduction.
- 1178 : Ciarlet, exercices d'analyse numérique matricielle et optimisation, référence Lyon exacte; CiNii documente la traduction anglaise des deux ouvrages français, cours et exercices, confirmée par Cambridge.
- 1316 : Denis Serre, titre original français confirmé par Springer et Dunod, citations Lyon et ENS Bretagne exactes.
- 3121 : Bourbaki, Fonctions d'une variable réelle, citation Scribd exacte; bibliographie officielle et traduction Springer établissent la version française originale, sans choix de volume ou de tirage.

Les réserves sur Bauer (versions anglaises successives non départagées) et le titre trop abrégé de Cartan 3142 sont maintenues dans la revue individuelle.

Quatorze champs édition NULL renseignés, aucune année ni ISBN changé. Totaux **1268 années, 708 éditions, 796 ISBN**. La file conserve les 3288 clés : 2564 A_REVOIR, 55 HOLD_DATE, 45 HOLD_EDITION et 624 ajouts cumulés. Aucun changement de titre, d'auteur, de sujet, de volume, de citation, de stock, de date existante, d'ISBN ou de dépendance.

## Vérification

Aperçu, application, annulation et rejeu : procédure isolée PostgreSQL 17.12 port 55555. Empreintes du CSV et de la file dans `logs/metadata/437_queue_check.txt` et canonique dans `logs/metadata/437_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/437_metadata_test.txt`, exit 0.
