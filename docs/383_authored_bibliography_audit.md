# Revue A13 (383) — bibliographies d'auteur datées, sans attribuer un support

Base publique 382, commit `2f3c151061c3b8297d581f7fab445a782a617c94`, catalogue SHA-256 `c54b55a9a83257106a8cd413bb4e716a84eff01d9bed9bd3e6f13a88620d3c70`, file SHA-256 `f4ca5723105651225ea43e28c7720c2952d6043dac1dadf10dc500576d805229`. 2 320 notices, 793 ISBN renseignés, 1 527 réserves.

## Méthode et couverture

Recherche distincte de A12 (inventaires physiques à dates historiques) : une bibliographie d'auteur, même datée, ne prouve pas une possession ou une reliure. Sa date de création/version documentée peut exclure une manifestation publiée plus tard ; il faut encore prouver le titre/édition/support exacts et l'absence de collision. `scripts/review/audit_383_bibliography_cutoffs.py` contrôle les empreintes, examine **les 1 527 HOLD et 1 827 citations projetées**, joint lignes CSV originales/réparées aux notices et enregistre tous les motifs. Les 11 sources ont une borne de version ou de rédaction explicite, et non une date de capture récente. Le script et ses tables sont entièrement reproductibles.

| Source originale | Date retenue | Références HOLD |
|---|---:|---:|
| Antoine Barrier, développements | 21 nov. 2024 (dernière mise à jour imprimée) | 12 |
| Antoine Barrier, leçons | 2 juin 2021 (dernière mise à jour imprimée) | 17 |
| Benjamin Dadoun, couplages | 8 nov. 2014 (création du PDF original, indice plus faible) | 37 |
| Florent Bréart, Coindesmaths | guide 2021, création/modification PDF 29 juin 2022 | 22 |
| Naereen, références maths/info | 8 mars 2021 imprimé | 109 |
| Damien Thomine, Paris-Saclay | session 2022–23, document fixe créé 15 juin 2022 | 30 |
| Jill-Jênn Vie, développements | 25 octobre 2014 imprimé | 17 |
| MegaMaths blog, témoignages de candidats | 2 mai 2018 imprimé (témoignages, pas liens dynamiques) | 37 |
| Pierre Le Barbenchon | session 2018/19, PDF original 21 juillet 2020 | 18 |
| Jimmy Lamboley | version 5 février 2023 imprimée | 38 |
| Clémentine Lemarié-Rieusset, ENS Cachan | 2019 imprimé, PDF 5 août 2019 | 35 |

**372 références, 326 notices distinctes**, 1 201 hors périmètre. Les dates de dernière mise à jour permettent une borne prudente, non une certitude que chaque citation date de la session indiquée. L'original de Zindy dont l'URL contient `2017` est explicitement mis à jour en décembre 2026 ; il n'est pas un témoin historique 2017. Même prudence pour UPMC 2027, Toulouse, Brest et les autres pages dynamiques. Un PDF généré par impression d'une page web en 2026 ne donne pas une date antérieure de rédaction. Pour Dadoun la date de métadonnée PDF originale ne suffirait jamais à elle seule à attribuer un ISBN : elle sert seulement à présélectionner des cas à vérifier par le contenu.

Les 326 notices de la cohorte : 62 avec seulement des ISBN candidats déjà occupés (équivalents ISBN10/13 compris), 38 codes candidats libres sans indice chronologique traversant la borne, 216 sans discriminant de date, 7 indices numériques avant/après, 3 chaînes uniquement postérieures. Les nombres à quatre chiffres dans les anciens motifs ne sont **pas automatiquement des dates** (parfois ID de notice ou audit) ; les groupes sont des filtres, pas de nouvelles preuves. Le détail est auditable dans `logs/metadata/383_bibliography_cutoffs.tsv`, `383_bibliography_sources.tsv` et `383_bibliography_cutoffs.txt`.

## Cas ciblés et conclusion

- 1577 Rudin : 3e édition citée Dadoun en 2014, mais édition 1998 attribuée à 1310 et manifestation 2009 également antérieure à 2014 ; 2020 seule exclue, le support n'est pas identifié. 1627 Rombaldi : la source 2018 ne tranche pas la citation contradictoire 2020, et la première édition exacte 2017 a désormais l'ISBN de 2493 (lien source direct). Pas de transfert.
- 1911/1912 Sorosina : les chiffres 2021 et 2074 de l'ancien motif désignent des notices, non des dates ; les 2074/2075 du témoignage 2018 ne donnent que « les deux Sorosina ». Les séries/tomes ne peuvent pas être reconstruits.
- 2087 Kieffer : édition 2025 postérieure au témoignage 2018 exclue, mais 2017 est déjà 1954 et un titre plus ancien de 1998 reste possible. L'original dit seulement « Le Kieffer », pas d'ISBN.
- 2989 Hauchecorne : 2025 exclue par le texte original de 2019, mais l'original 2003 et la présentation 2014 sont tous deux possibles. 2990 Hauchecorne/Suratteau : 1996, 2008 et 2019 restent possibles. La capture 2022 n'est pas la rédaction. Le texte introductif fait des recommandations, non un inventaire physique d'exemplaires datés.
- 986 Hiriart-Urruty : chiffre 2037 = autre notice imprimée, pas une date ; papier déjà identifié ailleurs, deux formats numériques sans lien discriminant. 2068 Daniel Li : le [premier imprimé 2013](https://www.editions-ellipses.fr/fr/accueil/6558-16887-cours-danalyse-fonctionnelle-avec-200-exercices-corriges-9782729883058.html), ISBN10 2729883053, est déjà 1016 ; [seconde édition](https://www.editions-ellipses.fr/fr/accueil/15591-cours-danalyse-fonctionnelle-avec-200-exercices-corriges-2e-edition-9782340097995.html) 2024 déjà 1090. Le témoignage 2018 ne fournit pas un nouvel ISBN. 2069 : [Intégration et applications](https://www.editions-ellipses.fr/fr/accueil/6557-integration-et-applications-cours-et-exercices-corriges-9782340013087.html) 2016, mais titre source abrégé « Intégration » et autre notice 358 exacte, aucun lien ou discriminant original supplémentaire. Maintenir les deux distinctes.
- 2072 Freslon : [deuxième édition 2014](https://www.decitre.fr/livres/mathematiques-exercices-incontournables-mp-mp-9782100712694.html), [troisième édition 2018](https://catalogue1.biblio.enp.edu.dz/index.php?id=40320&lvl=notice_display), et première antérieure ([Temouchent](https://buce.univ-temouchent.edu.dz/opac_css/index.php?id=415&lvl=author_see)). Le témoignage de mai 2018 ne fixe ni ordinal ni support. Même si la troisième édition était postérieure à la rédaction, ce ne serait pas une preuve suffisante entre les deux premières.
- Les autres groupes sont des décisions antérieures avec supports concurrents (80, 993, 994, 1444, 1604, 1605, 1827/1829/1832, 1864/1868/1869, 2207, 2214, 2225, 3052, 3062, 3090), coéditions/doublons (1448, 1465/3018, 1593/3006, 1845/2647), séries et cours ou références trop sommaires. Les 62 candidats occupés ne sont jamais reportés sur une autre notice. Les 216 sans discriminant sont documentés sans interroger à nouveau les mêmes autorités en l'absence d'indice nouveau.

**Résultat A13 : aucun ISBN supplémentaire suffisamment prouvé.** Cette revue ne prétend pas démontrer qu'aucune donnée bibliographique nouvelle ne pourra apparaître ultérieurement. Elle constate qu'aucune chronologie distincte n'autorise une attribution supplémentaire, sans abaisser les exigences. Aucune migration, aucune modification de la file historique, aucun dump artificiel, aucun push. Le catalogue réel reste au 382 ; la seconde passe indépendante B13 doit être évaluée séparément avant clôture.
