# Passe B9 — Identifiants bibliographiques autres que l'ISBN

Base 378, source `439a0657a9ebc745b7472b2ff22b1327ea210222`, main journalisé `e6448d1a8d76a87c4407d29280a77ee4a387635d`, projection SHA-256 `ac27db219bb37a71b3514078ccaf1ee931792a9805a85bf5528000de483074e3`. 785 ISBN et 1 535 réserves, aucune modification.

## Couverture et résultat

Le nouveau filtre, distinct de la recherche d'ISBN littéraux (A1/A5) et des anciens numéros de catalogues (B7), recherche les identifiants de manifestation ou d'œuvre : DOI, PPN Sudoc, ARK et cb de la BnF, OCLC, LCCN, Open Library, DNB, NLA et quelques formes stables. Un DOI d'article, un ARK de série ou une notice d'œuvre ne sont pas un ISBN d'édition.

- Les 1 535 lignes du registre, les **1 840 lignes de citation de la projection** (quatre champs : identifiant de livre, fichier, ligne, identifiant d'import), 1 840 lignes de 42 CSV originaux et 269 témoins CSV réparés sont parcourus. Aucun identifiant de ces types ne figure directement dans les champs originaux. 132 occurrences de preuve dans le registre, pour 87 notices, dont 66 DOI, 38 codes BnF et 28 ARK (avec recouvrement).
- Toutes les archives disponibles de ces 42 sources sont examinées : 20 HTML, 1 XHTML et 39 PDF, texte et annotations URL; zéro échec de conversion et aucun identifiant de ces formes trouvé dans les références originales. Pas de tentative d'accéder au contenu d'un livre commercial.
- Complément historique : 153 notes bibliographiques (106 notes anciennes et documents metadata/authority). 132 notices ont une ligne explicite de revue associée à un identifiant (163 occurrences). 66 occurrences sur 59 notices sont nouvelles **par rapport aux champs du registre**, non nouvelles dans les dossiers historiques. Le lien doit être appliqué au bon titre/volume, et à la bonne manifestation. La totalité de cette présélection a été confrontée aux motifs existants.

## Exclusions vérifiables

- Lesfari 260 : la [notice BnF cb43526378c](https://catalogue.bnf.fr/ark:/12148/cb43526378c) figure en revue 055. La citation 2208 est datée 2012 et désigne le même titre/auteur ; aucun nouveau discriminateur de l'original 260, ne pas répartir entre eux.
- Pham 1289 : [Sudoc 013006177](https://www.sudoc.fr/013006177) déjà identifié par revue 064, publications 1968/69 pré-ISBN non établies, attribution du préfacier non pertinente.
- 359 Geddes/Czapor/Labahn : OCLC 45843097 présent en revue 089; titre identique, mais ancien Kluwer vs Springer et supports distincts, pas de nouveau choix par l'original. Les codes OL de Cartan 555 et Titchmarsh 416 décrivent d'autres éditions ou un niveau œuvre, pas l'identité des exemplaires.
- 2337 Choquet-Bruhat : PPN 002236729 avait été examiné en revue 374 sans preuve de numéro imprimé dans la notice; ISBN du même ouvrage déjà 580. Pas de transfert.
- 2441/2445 Guinin : ARK historique décrit le **tome 4**, pas les tomes 1/5; l'agrégat 1993 ne discrimine aucune date de publication par volume. 478 sous une ligne à plusieurs IDs reçoit de la regex le code BnF Warusfel (autre titre), explicitement exclu. Des liens de revue de série peuvent de même pointer vers le voisin plutôt que vers le titre exact (Polya/Szegö ou Henrici).
- 1094, 373, 1081, 257, 2985, 404, 2066, 2941, 171, 2712 et autres : identifiants de manifestation déjà attribués, maintien. 1836, 2184–2186, 3052, 379, 213, 380, 416, 1805, 1810, 2375, 3140, 3180, 1176 : dates/éditions/supports ou identité de titre déjà explicitement concurrents; aucune source première nouvellement discriminante. 2111, 2112, 2121, 2131, 2160 : articles/manuscrits avec DOI, pas de transfert d'ISBN.

Ces résultats ne prétendent pas que toutes les bases d'autorité du monde ont été interrogées, ni que les 1 535 ouvrages n'ont aucun ISBN. Ils montrent que les identifiants des sources et les preuves historiques les plus précises n'apportent pas d'autre preuve exploitable. Les nouvelles recherches ne doivent pas répéter des cas documentés sans nouveau témoin.

**B9 : zéro nouvel ISBN sûr.** Le résultat indépendant A9 doit être pris en compte avant une décision de clôture. Les scripts, commandes et résultats sont conservés dans le journal; aucune requête de métadonnée externe répétée dans B9.
