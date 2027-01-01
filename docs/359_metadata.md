# Complétion des ISBN — checkpoint 359

## Périmètre et méthode

55 mentions historiques `4_DATE/MENTION_HISTORIQUE_A_RELIRE` (IDs 1901–3034), deux cohortes indépendantes 35 + 20. Les passages historiques précis, les sources originales et les annotations des PDF archivés ont été relus avant décision. Les métadonnées déduites d'une édition originale ne constituent pas une preuve du support. Les anciens refus sont maintenus sauf discriminant nouveau. La recherche d'une manifestation concurrente peut être négative sans prouver son inexistence ; seules les manifestations déterminées par la source ou le seul imprimé documenté et explicitement daté, sans doublon concurrent de même date, sont retenues. Les 53 réserves sont documentées individuellement dans `data/review/isbn-review-359.csv`.

## Deux ajouts seulement

| Notice | ISBN | Justification |
| --- | --- | --- |
| 1993 | 9782807315624 | Rombaldi, *Exercices et problèmes corrigés pour l'agrégation de mathématiques*. Le PDF original Les Livres, p.4, donne l'édition De Boeck 2018, poche, titre et auteur, et l'annotation Amazon `/dp/2807315623` (ISBN10) ainsi que la recherche Fnac de l'ISBN13 exact. Éditeur et exemplaire Biskra corroborent. Aucun équivalent au catalogue. |
| 2208 | 9782729876296 | Lesfari, *Distributions, analyse de Fourier et transformation de Laplace*, référence originale Le Barbenchon `LES12` identifiée dans sa bibliographie intégrale (revue 072), Ellipses 2012. Seul imprimé documenté pour le titre exact et cette année, ISBN éditeur/BnF broché, bibliothèques BBA et Mostaganem. La référence 260 est indifférenciée, sans date. Aucune autre notice de même date ni ISBN équivalent. |

Le script `scripts/review/check_isbn_359_pdf.sh` reproduit la lecture des pp3–4 et l'extraction des annotations pertinentes du PDF archivé avec Poppler, sans contacter les marchands. La même source identifie précisément 1992 Karmati/Polteau 2020 et 1994 Objectif agrégation 2005 ; leurs ISBN sont déjà portés par 1685 et 1445. Aucun transfert, aucun doublon ajouté. 2205 Rouvière 2009, candidat imprimé exact 9782842251093, est maintenu HOLD parce que la notice 1576 porte déjà le même titre/date/édition sans ISBN. Le contrôle final l'a détectée malgré l'absence de 1576 dans l'index automatique de doublons. Les autres réserves incluent 1901 (catalogues 1978 sans ISBN), 2109 (PDF montre ISBN papier), 2111/2116 articles arXiv, 2224 (troisième tirage/édition), 2441–2445 (agrégat de cinq tomes et dates divergentes selon volume), 2512/2941/3003/3010 ISBN déjà affectés, 3022 choix utilisateur explicite. Aucun champ d'année, numéro d'édition, titre, crédit, domaine, source, stock ou relation n'a été changé. Les motifs et sources exacts figurent au CSV de revue.

## Résultat et vérifications

Base publiée 358 `01eca2401c8f92c039427cfd12d645090d3e953d`, projection de travail dérivée du 357 et des quatre ajouts 358, SHA-256 `770ef17b5ccaca14d1674701dd3b8adbed8369e8e08b5851700481a640579335`. Dump 358 restauré indépendamment avant application. SHA-256 canonique du lot `c1611cbed2039d15274fa2985ad414308a63369a0f0fcf628a20d8506a3360fc`.

- 2 320 notices, 3 221 liens sources, 726 ISBN renseignés et 1 594 absents. 64 domaines, 1 328 années et 1 960 éditions non renseignés, inchangés.
- 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle.
- Sur les 1 717 lignes initiales : 123 ajouts cumulés, 1 016 réserves concrètes, 329 mentions historiques à relire (27 priorité4, 302 priorité5), zéro référence `A_REVOIR`, 249 identités à préciser. Ne pas répéter les réserves sans preuve nouvelle.
- PostgreSQL 17.12 : archive 358 SHA valide, prévisualisation sans écriture ; cinq refus attendus (identité/provenance, collision ISBN-10 équivalente, annulation prématurée, répétition, modification manuelle). Le véritable point d'entrée de migration/restauration est exercé. Voir `logs/metadata/359_metadata_execution.md` pour le résultat final : application exacte, 21 empreintes protégées, annulation avec 23 empreintes identiques à la base, réapplication identique (exit 0).

Aucune publication distante, export, modification du site ni de ses données personnelles n'est exécutée par cette revue indépendante ; le déploiement 359 reste hors périmètre de la validation.
