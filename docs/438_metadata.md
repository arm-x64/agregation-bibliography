# Checkpoint 438 — éditions documentées

Base : catalogue 437, commit final `5834749bcb94bc9d80b51a6fba2a5d5967d320bd`. Le criblage distinct `screen_438_dated.py` conserve 195 notices sans ISBN, année renseignée et édition à revoir, en excluant les revues individuelles précédentes. Deux réserves sont rouvertes uniquement à la suite d'une preuve nationale nouvelle.

- 497, 2578 : Bender et Orszag, titres originaux jury et Rennes, McGraw-Hill. CiNii documente l'édition internationale 1978, langue anglaise, même titre et étendue que le texte initial, avec l'ISBN que le détaillant attribuait à 1981. Springer identifie la republication ultérieure. Le seul qualificatif original de langue anglaise est ajouté; aucune édition internationale n'est attribuée aux exemplaires, ni ordinal, ni tirage, ni ISBN.
- 750 : Kung/Rota/Yan, titre exact du jury Cambridge. Le feuillet de copyright identifie expressément la première publication 2009, avec les deux reliures identifiées séparément et la version numérique ultérieure. Une recension LMS contemporaine confirme les deux manifestations imprimées. Qualificatif d'édition originale seulement.
- 830 : Niven, Irrational numbers, jury MAA. La bibliographie mathématique d'Oberlin identifie expressément le quatrième tirage de 1997 de l'édition 1956; MAA et Cambridge documentent l'original. Aucun tirage attribué aux deux exemplaires; date et ISBN inchangés.
- 1052 : Körner, exercices de Fourier, distinct du cours dans la ligne du jury. Le feuillet copyright officiel Cambridge déclare la première publication 1993, et le catalogue contemporain LMS ainsi que l'auteur confirment l'identité. Qualificatif d'édition originale, aucun support ni tirage sélectionné.
- 1175, 578, 2622, 3122 : Choquet, Topologie. Références françaises exactes, CiNii et bibliographie historique identifient le texte français Masson et sa traduction. Seule la version française du texte original est indiquée.
- 1197, 618 : Dieudonné, Fondements de l'analyse moderne, premier tome. CiNii et Persée identifient la traduction française de l'anglais; références de Lyon et du jury exactes. 619 : second tome, version française du texte original. Les notices CiNii/CUTN distinguent précisément le texte original français des tomes suivants de l'original anglais du premier.
- 684, 685, 686 : Godement, Analyse, trois tomes explicitement distincts dans la liste du jury. Les éditions anglaises Springer et leur documentation identifient les originaux français. Aucun volume, exemplaire, ISBN, année ni ordinal attribué.
- 1831 : Gondran/Minoux, Graphes et algorithmes. Référence Naereen exacte; INRIA et Texas A&M attestent l'original français et sa traduction anglaise, sans choix de publication ou tirage.

Les réserves sur Stein/Shakarchi (pas de nouvelle mention d'édition précise) et Le Gall (notes contre ouvrage) sont maintenues dans la revue individuelle.

Seize champs édition NULL renseignés, aucune année ni ISBN changé. Totaux **1268 années, 724 éditions, 796 ISBN**. La file conserve les 3288 clés : 2548 A_REVOIR, 55 HOLD_DATE, 45 HOLD_EDITION et 640 ajouts cumulés. Aucun changement de titre, d'auteur, de sujet, de volume, de citation, de stock, de date existante, d'ISBN ou de dépendance.

## Vérification

Aperçu, application, annulation et rejeu : procédure isolée PostgreSQL 17.12 port 55556. Empreintes du CSV et de la file dans `logs/metadata/438_queue_check.txt` et canonique dans `logs/metadata/438_generation.txt`. Aucune publication distante par cet agent.

Validation réussie : six refus attendus, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/438_metadata_test.txt`, exit 0.
