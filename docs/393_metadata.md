# Checkpoint 393 — années et éditions bibliographiques

Base : checkpoint 392, 2 320 notices, 3 221 citations, 107 dépendances. Ce lot ne modifie que les années de publication et les mentions d'édition jusque-là absentes. Aucune modification d'ISBN, de titre, d'auteur, de volume, de domaine, de provenance ni de stock.

## Revue des années avec ISBN

Les 28 champs année encore actifs avec ISBN avaient tous déjà fait l'objet de recherches nationales consignées dans 386–392. L'écran reproductible `scripts/review/screen_393_years.py` conserve ces antécédents. Cette passe exploite les témoins complémentaires éditeur et institutionnels, sans répéter la même requête nationale. Les preuves individuelles figurent dans `data/review/date-edition-decisions-393.csv` et dans la file de revue.

Quatorze années retenues : 455 (1978), 457 (1986), 460 et 461 (1977), 503 (1977), 729 (2005), 765 (1990), 774 (1991), 819 (1996), 864 (1984), 895 (2009), 908 (1992), 952 (1988), 2324 (1997). Le dépôt légal est une année bibliographique de la manifestation, non la date d'un exemplaire physique particulier. Les notices 455, 460 et 461 ont une indication nationale de tirages ordinaires ultérieurs. Pour 765, le même ISBN désigne le dépôt légal Gabay 1990 avec tirage 1997 explicitement documenté. La notice 503 reste sans domaine : le champ NULL est comparé exactement, non comblé.

Quatorze réserves documentées : 456/459 (dates concurrentes ou manifestation de nouveau tirage), 480, 845, 846, 874, 888 (discordances bibliographiques), 490 (sources commerciales divergentes), 508 (1977 vs édition revue 1979), 545 (2023/2024), 574 (2010/2011), 1062 (1997/1998 vs révision 2019), 1063 (copyright vs parution ultérieure non résolue), 2339 (éditions distinctes malgré identifiant partagé). Pas de déduction de date à partir de la seule présence en rayon.

## Revue indépendante des citations originales sans ISBN

Onze années supplémentaires sont fondées sur le titre, le volume, l'auteur, l'imprimeur/éditeur et les sources originales préservées, corroborés par des sources nationales, institutionnelles, auteurs ou éditeurs : 1183/1184 Comtet, PUF 1970 (deux volumes); 2768 Lang, tome II InterÉditions 1976; 2894 Stanley, Wadsworth & Brooks/Cole 1986 (1st edition explicite); 2927 Young/Gregory, Dover 1988 (Reprint explicite, non date du premier éditeur); 2337 Choquet-Bruhat, Masson 1973; 1231 Gostiaux, tome V 1995; 1327 Trignan 2004; 2035 Dumas 1999; 2869 Rombaldi 2005; 255 Saux-Picart/Rannou 2002. Aucune réattribution d'ISBN d'une notice connexe. Les deux mentions d'édition retenues sont littérales et liées à cette édition précise.

## Contrôles et reproductibilité

Les fichiers de décision distinguent les ajouts des réserves. 25 notices, 25 années et 2 mentions, 0 ISBN changé. Total attendu : 795 ISBN, 1 157 années, 443 éditions. La file conserve les 3 288 clés champ/notice ; 2 938 A_REVOIR, 57 HOLD_DATE, 45 HOLD_EDITION et 27 nouveaux champs AJOUT_393 (248 ajouts cumulés).

Génération : `python scripts/review/build_metadata_393.py ../catalogue392-root.json`, puis `python scripts/review/build_393_sql_tests.py`. Canonique SHA-256 8474855f8e032f2ab6ca5a3515c1fae070d66708c1978c847acf89a418fc5502 ; file SHA-256 1fb1bdbe2fc4324663ef8375aaea0f8b97afb36e8366ab9e720189013db88adf. Les scripts SQL prévisualisent, appliquent et annulent le lot. La comparaison d'identité `EXCEPT` est NULL-safe (notamment le domaine de 503); la représentation canonique emploie la chaîne vide pour NULL. Le premier essai a montré qu'une contrainte temporaire historique interdisait NULL : elle a été corrigée dans le nouveau générateur uniquement. Les tests vérifient explicitement l'ensemble exact des 64 domaines toujours NULL, ainsi que l'indépendance du graphe et des autres valeurs. Le journal d'exécution consigne les résultats de la restauration et des contrôles PostgreSQL 17.12 indépendants. Aucun push ni déploiement n'est effectué par cette préparation.
