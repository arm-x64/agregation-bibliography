# 388 — années des manifestations déjà munies d'un ISBN

Base 387 vérifiée, 2 320 notices / 3 221 sources / 107 dépendances. 795 ISBN, 1 083 années et 399 mentions d'édition avant ce lot.

## Recherche

Le script `scripts/review/screen_388_known_years.py` a extrait **80 champs année A_REVOIR** avec ISBN présent (36 preuves ISBN des migrations récentes, 44 antérieures). Les 80 notices ont été examinées, dont **59 nouveaux ISBN interrogés au Sudoc** (21 déjà interrogés en 387; résultats précédents repris sans requête répétée). 3 erreurs (2 HTTP404, 1 HTTP503) ont été enregistrées. Les vérifications supplémentaires ont porté sur 20 + 8 notices d'éditeurs ou distributeurs (public bibliographic pages only). Les extraits des pages ont été filtrés par `scripts/review/sanitize_388_logs.py` pour supprimer le code frontend, les coordonnées étrangères au livre et les lignes non bibliographiques; les sorties brutes sont conservées dans le dossier local de recherche, non intégrées au dépôt.

Les dates concernent la publication bibliographique du format déjà identifié, jamais l'impression d'un exemplaire particulier. Lorsque le Sudoc donne une date d'édition conforme à l'éditeur et explicite en champ305 que les dates suivantes sont des tirages, la date de publication est dissociée de celles des tirages (496,859,1321,2631,2886). Pour 865, la notice individuelle du tome II porte le bon ISBN10 (malgré 073 erroné), DL1985 et tirage1993; le BnF agrégé confirme 1984–1985 et le volume distinct. Aucune valeur ISBN n'est modifiée. Les dates numériques sont celles de l'eISBN exact (984,985,1700,1706,1707,1709,1711,1720), non le millésime de distribution ultérieure par une autre plateforme. Les années 2001 de 514 et 2002 de 252 résultent d'une date de parution explicite éditeur/distributeur et d'une corroboration indépendante; les divergences de copyright/catalogue ou de librairie sont signalées dans la preuve. Pour Knuth tome I, publication 1997 et copyright1998 sont explicitement distingués sur la fiche imprimée; tome III publié1998.

Trois mentions d'édition explicitement attestées ont aussi été complétées : 554 (éditeur EDP première édition, date non résolue), 739 (3rd edition), 1668 (seconde édition confirmée par fiche exacte et notice nationale). Les réserves demeurent pour 318 copyright seulement, 263 deux dates, 724 dates divergentes, 782 association année/ordinal non corroborée, 772/773/775 année éditeur et date nationale divergentes bien que tirages ultérieurs établis, etc. Les autres 29 années non retenues demeurent A_REVOIR pour une source complémentaire, et les nouvelles preuves nationales demeurent dans les logs. Aucune correction des champs ISBN, auteurs, éditeurs, titres, sujets, stocks ou sources.

## Résultat

| Champ | Avant | Ajout | Après |
|---|---:|---:|---:|
| ISBN renseignés | 795 | 0 | 795 |
| Années renseignées | 1 083 | 35 | 1 118 |
| Editions renseignées | 399 | 3 | 402 |

36 notices, 38 valeurs. CSV `data/review/editions-388.csv`, empreinte canonique `6a2737d580f8d9ac1f787af70f21c442d7cfe96ae503b552434d1b13039a3148`. File `date-edition-queue-388.csv` : 3 288 clés inchangées; A_REVOIR 3068, AJOUT_386 115, AJOUT_387 15, AJOUT_388 38, HOLD_DATE 39, HOLD_EDITION 13. Les décisions antérieures et les raisons ISBN sont préservées. Les décisions individuelles dans `date-edition-decisions-388.csv` contiennent les preuves et limites.

## Validation

Test local isolé PostgreSQL17.12 : archive 387, aperçu/apply, six refus, rollback/replay, comparaison des champs non changés et des 21 empreintes protégées, contrôle des 23 empreintes après rollback, validation du graphe et des compteurs. Script `scripts/bash/restore_388_metadata_test.sh`; journal `logs/metadata/388_metadata_execution.md`. Aucune écriture distante ou publique par l'agent; intégration et vérification entrée utilisateur par le parent.
