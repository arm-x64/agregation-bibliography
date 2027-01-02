# Checkpoint 419 — éditions et traductions vérifiées

Base : catalogue 418, commit final `6f14f6ffb551da80e76eeba83bec51970df76825`. Cinq indications d’édition, exclusivement dans des champs NULL. Totaux **1 261 années, 603 éditions, 796 ISBN**.

Le filtre `scripts/review/screen_419_foreign_publishers.py` examine les notices sans ISBN ni édition, dont l’éditeur ou la réserve ISBN mentionne divers éditeurs anglophones (Cambridge, AMS, SIAM, Dover, Princeton, Oxford, MIT Press, Routledge, Chapman & Hall). Liste intégrale dans `logs/metadata/419_foreign_publishers.txt`. Les quatre décisions issues de ces pistes portent sur un qualificatif invariant des manifestations plausibles, la cinquième sur un ISBN connu vérifié indépendamment par l’agent principal.

| Notice | Indication vérifiée |
|---|---|
|81 Gantmacher|English translation from Russian : Chelsea original, AMS et autres traductions anglaises traduisent le même original russe. Aucun volume, traducteur, ordinal ou date attribué.|
|677 Garling|1st edition : bibliographie de cours de mathématiques KIT explicite première édition et ISBN exact du broché; page de garde de l’éditeur relie les deux reliures 2007 et MAA confirme le livre.|
|783 Liret|1re édition : ISBN exact Dunod, année2006 déjà renseignée; éditeur et Sudoc concordent malgré un tirage ultérieur2012. Le titre existant est préservé.|
|1433 Henle|1st edition : Rutgers explicite première édition du Dover1994, identifié par CiNii comme republication du Freeman1979 original; source scientifique Pretoria confirme.|
|2973 Artin|English translation of the German edition (1931) : MAA et national confirment deux manifestations anglaises, 1964 Holt et 2015 Dover, de la même traduction.|

Les preuves et réserves individualisées sont enregistrées dans `data/review/date-edition-decisions-419.csv` et `data/review/date-edition-review-419.tsv`. En particulier Kirwan101 est exclu : une thèse cite une première édition1995 alors que Cambridge identifie la publication1992, et aucun témoin supplémentaire n’établit l’ordinal. La mention « premier volume » dans les ouvrages Princeton n’est pas assimilée à une première édition. D’autres documents Cambridge ou AMS ne fournissent pas d’ordinal incontestable. Aucun champ ISBN, titre, auteur, éditeur, volume, sujet, citation ou stock modifié. Les 64 sujets NULL restent inchangés. La file conserve toutes ses 3288 clés : 2673 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION, 512 ajouts cumulés.

## Vérification

Le SQL réversible protège l’identité et les données non ciblées; le test négatif vise la notice ISBN connue 783. Les contrôles sont exécutés dans PostgreSQL 17.12 restauré en cluster isolé. Empreintes du CSV et de la file dans `logs/metadata/419_queue_check.txt`, empreinte canonique dans `logs/metadata/419_generation.txt`. Aucun export, aucune publication distante, ni déploiement par cet agent.

Validation PostgreSQL 17.12 réussie : aperçu, six refus attendus, application, annulation et rejeu, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle. Le journal `logs/metadata/419_metadata_test.txt` se termine par « all standalone validations passed », exit 0. Le filtre a produit 59 lignes.
