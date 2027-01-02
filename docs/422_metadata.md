# Checkpoint 422 — versions académiques retrouvées

Base : catalogue 421, commit final `2eb1da47daa8f90778211fe1088e5c8d9f8eaf36`.

Les notices académiques 3016, 3027, 2165, 3047 et 3061 sont examinées en s’appuyant sur leurs références originales, non sur la seule date d'une capture web ou la date de création PDF. Les scripts `screen_422_academic.py`, `check_422_academic.py` et `check_422_saint_raymond_date.py` conservent les vérifications reproductibles. Ils consultent seulement les documents académiques directement référencés, sans recopier leur texte intégral; les coordonnées de contact figurant dans la page de titre sont omises du journal publiable.

- 3016, Jacques Féjoz, Intégration et probabilités : lien explicitement annoté au sein de la bibliographie Lamboley p. 536, consulté par l’auteur de la bibliographie le 12 novembre 2019. Le lien anciennement inaccessible répond désormais HTTP200; la page de titre du document identifie précisément auteur, titre et date 2014. SHA-256 `8db1a98db5aa48463c374127c6fce34eec7d670789447a5071cbc6d6c37134ea`. Renseigner seulement l’année de cette ressource académique.
- 2165, Jean Saint-Raymond, Topologie, Espaces Normés, Calcul Différentiel et Variable Complexe : le PDF fourni par l’auteur est identique octet pour octet au fichier lié original Patrois, SHA-256 `2a1f15f4e1d7297208d0ffd340875d8cdbaa360e575bf44445003e91a8d92daa` (audit 071). Page 2 : « Version mise à jour le 1 Décembre 2003 ». Renseigner l’année 2003 et la mention précise de version académique.
- 3027, Gontier : la bibliographie Lamboley 536 lie bien le cours Gontier (et non le cours Frouvelle, situé à proximité). Le fichier actuel indique version du 7 mai 2021, cours 2020–2021; le champ protégé mentionne cours 2017–2020. Impossible d’attribuer l’année de la nouvelle version sans résoudre cette contradiction. Année maintenue NULL.
- 3047, Perrin : ancien et nouveau fichiers ne permettent pas une équivalence fiable, notamment des paginations distinctes. Ni la date de conférence ni celle de sa vidéo ne justifient une datation de ce texte.
- 3061, Tonon : le lien Google Viewer original demeure non résolu; aucun nouveau millésime fiable.

Les nouveaux témoignages sont consignés individuellement dans `data/review/date-edition-decisions-422.csv` et `data/review/date-edition-review-422.tsv`. Aucune allocation d’ISBN, aucune édition commerciale déduite, aucune modification de citation, de stock, de titre, d’auteur, de sujet ou de donnée préexistante.

## Vérification

Deux notices, deux années, une mention de version : totaux **1 264 années, 616 éditions, 796 ISBN**. La file conserve ses 3288 clés : 2657 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 528 ajouts cumulés. La cohorte complémentaire indépendante de 35 notices Hermann et autres éditeurs n'a fourni aucun ordinal national supplémentaire; Fresnel 2697/2698 restent à examiner.

Le test PostgreSQL 17.12 isolé (port 55540) s’est terminé avec succès : aperçu, six refus attendus, application, annulation et rejeu, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle; 64 sujets NULL préservés. Journal `logs/metadata/422_metadata_test.txt`, exit 0. Empreintes du CSV et de la file dans `logs/metadata/422_queue_check.txt`, canonique dans `logs/metadata/422_generation.txt`. Aucune publication distante par cet agent.
