# Checkpoint 429 — dates et éditions documentées

Base : catalogue 428, commit final `58eb882136e5abe688d888b773297866dad5700e`. La présélection reproductible `screen_429_dated.py` conserve 280 notices sans ISBN dont l’année est renseignée et l’édition reste à revoir, après exclusion des revues individuelles précédentes.

- 202 et 2216 : Garey et Johnson, *Computers and Intractability*, première édition explicitement indiquée par deux cours universitaires indépendants (Victoria et Amrita) et dans la bibliographie d'une thèse de Tours avec l'ISBN du broché; Toulouse confirme l'autre reliure originale. La référence GJ79 est datée (audit 072); la première référence est générique mais porte le titre et les auteurs distinctifs. Pas d'autre édition révisée attestée pour ce titre. Ni ISBN ni support attribués.
- 490 : Basili et Peskine, *Algèbre*, Diderot 1995. Nouvelle preuve nationale du dépôt légal de l'ISBN exact, corroborée par la bibliographie institutionnelle; les dates de commerce postérieures ne permettent pas d'identifier le tirage d'un exemplaire.
- 510 : Berger, *Géométrie vivante*, Cassini. Nouvelle notice nationale de l'ISBN exact, corroboration CiNii, recension savante identifiant expressément l'original français paru en 2009, distinct de l'ouvrage anglais de 2003. Date 2009 et libellé original français sans ordinal. La précédente réserve est consignée dans la preuve et n'est levée que sur ces nouveaux témoins.
- 1420 : Boyer, *Algèbre et géométries*, Calvage & Mounet. Nouvelle notice nationale du dépôt légal de l'ISBN exact et deux catalogues universitaires attestent 2015; le nom du fichier du communiqué antérieur ne constitue pas une date de publication.
- 2636 : Cousineau et Mauny, édition originale française. ISBN existant et original Rennes concordants; recension Cambridge et bibliographie INRIA distinguent expressément le texte français de sa traduction anglaise. Pas d'ordinal inféré.

Les huit réserves relatives aux notices 121, 2838, 2485, 2489, 2603, 2514, 2941 et 2476 sont détaillées dans `date-edition-review-429.tsv`. Éditeurs et bibliothèques attestent certains titres mais ne résolvent pas l'ordinal, l'édition physique ou la date exacte. La cohorte complémentaire de recherche nationale a élucidé trois dates auparavant réservées et deux libellés de version originale. Les motifs et pièces précédentes des trois réserves résolues sont conservés dans le CSV et la file.

Six notices, trois années et quatre libellés d'édition ajoutés dans des champs NULL exclusivement. Totaux **1268 années, 642 éditions, 796 ISBN**. Les 3288 clés de revue restent présentes : 2630 A_REVOIR, 55 HOLD_DATE, 45 HOLD_EDITION et 558 ajouts cumulés. Aucun changement de titre, d’auteur, de sujet, de volume, de citation, de stock, d’ISBN, de date existante ou de dépendance.

## Vérification

Aperçu, application, annulation et rejeu : procédure isolée PostgreSQL 17.12 port 55547. Empreintes du CSV et de la file dans `logs/metadata/429_queue_check.txt` et canonique dans `logs/metadata/429_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/429_metadata_test.txt`, exit 0.
