# Checkpoint 434 — éditions documentées

Base : catalogue 433, commit final `57906d1d215d194b7d529655dfc62fc748b21fab`. Le criblage distinct `screen_434_dated.py` conserve 218 notices sans ISBN, année renseignée et édition à revoir, en excluant les revues individuelles précédentes, y compris les revues indépendantes.

- 1825 : Boissonnat et Yvinec, Géométrie algorithmique. L'erreur de titre dans la citation Naereen avait été explicitement résolue dans l'audit 068 à partir du contenu et de la bibliographie des auteurs. La préface du traducteur Cambridge et la bibliographie INRIA de Mariette Yvinec confirment l'original français Ediscience 1995. Le libellé porte uniquement sur la version originale française, et ne transfère pas l'ISBN de 524.
- 3008, 3009 : Cartan, références françaises Hermann 1961 et 1967 expressément datées dans Lamboley; la bibliographie historique et les notices institutionnelles documentent les originaux français et traductions ultérieures. Aucun ordinal ni tirage physique déduit.
- 556 : références jury et Rennes explicitement intitulées Calcul différentiel (1971), Hermann; le catalogue universitaire SIIDCA-CSUCA référence le titre français 1971; OBNB distingue la traduction anglaise de l'original français 1967. Seule la version de langue originale est indiquée; la date existante et les exemplaires restent intacts.
- 2610 : Cartan, Formes différentielles, Rennes titre et Hermann exacts, bibliographie historique identifie le texte français de 1967 comme original; pas de transfert du tirage ou de l'ISBN de 557.
- 2619 : Chatelin, Valeurs propres de matrices, référence Rennes exacte, bibliographie de l'autrice et note éditoriale SIAM distinguent original français Masson 1988, volume d'exercices 1989 et traduction anglaise augmentée ultérieure. Aucun ordinal ni ISBN.
- 1274 : Mignotte, Mathématiques pour le calcul formel. Les trois citations originales nomment le titre français; Springer confirme édition originale PUF1989 et traduction anglaise, Persée documente les traductions. Aucun ordinal ni transfert.
- 192 : Cormen et coauteurs, référence française exacte. Deux cursus interuniversitaires documentent les traductions des deuxième et troisième éditions; le catalogue universitaire identifie le titre original anglais. Seul le qualificatif de traduction invariant est ajouté.

Huit champs édition NULL renseignés, aucune année ni ISBN changé. Totaux **1268 années, 673 éditions, 796 ISBN**. La file conserve les 3288 clés : 2599 A_REVOIR, 55 HOLD_DATE, 45 HOLD_EDITION et 589 ajouts cumulés. Aucun changement de titre, d'auteur, de sujet, de volume, de citation, de stock, de date existante, d'ISBN ou de dépendance.

## Vérification

Aperçu, application, annulation et rejeu : procédure isolée PostgreSQL 17.12 port 55552. Empreintes du CSV et de la file dans `logs/metadata/434_queue_check.txt` et canonique dans `logs/metadata/434_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/434_metadata_test.txt`, exit 0.
