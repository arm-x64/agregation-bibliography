# Revue ISBN 364 — revue seule, sans migration

Base : manifeste 363 `c7ac89451faa666af4c22f0097167372d92e85d6`, projection de référence SHA-256 `26fa14917cc38a87eca625ba96a02d8771edfff228a620071568c3ce4ab6a918`.

55 mentions historiques de priorité 5 relues en deux cohortes disjointes (35 + 20), 55 réserves concrètes et aucun ISBN ajouté. Les sources originales Naereen, Jill-Jênn, Nouméa (PDF et annotations de liens), Megamathsblog mai 2018 et Patrois (HTML/XHTML) ont été relues. Elles comportent des références d'éditions contradictoires (Cormen quatrième dans le commentaire mais sous-titre troisième), des polycopiés ou articles sans manifestation commerciale, des titres et volumes abrégés, des éditions multiples ou des ISBN déjà présents sur une autre notice. Les dates effectivement relevées dans le PDF Jill-Jênn ne justifient pas un transfert de l'identifiant d'une autre notice. Nouméa recommande des livres physiques mais ne précise pas les éditions. Les sources conservées et les raisons individuelles figurent dans `data/review/isbn-review-364.csv` et `data/review/isbn-queue-364.csv` ; les indices antérieurs sont conservés dans les colonnes `prior_*`.

- 55 HOLD_CONCRET ; 0 ajout ; 736 ISBN présents, 1 584 absents, 2 320 notices.
- 1 281 réserves concrètes, 54 mentions historiques p5 à relire, 249 identités à préciser ; pas de nouvelles entrées A_REVOIR. La recherche doit continuer.
- Script de consultation des PDF `scripts/review/check_isbn_364_pdf.sh` conservé. Aucun téléchargement de document supplémentaire n'est nécessaire pour reproduire les constats sur ces archives.

Reproduction : `python scripts/review/isbn_queue_364.py ../catalogue363-reviewed.json`. Le script contrôle le SHA de la projection 363, version, 1 584 ISBN absents, cohorte exacte de 55 et partition des 1 717 lignes du registre. Il interdit tout ajout pour cette revue ; la population ISBN NULL reste identique après mise à jour de la file. Exécution réussie, y compris après précision des liens Patrois (voir journal).

Aucun SQL, export PostgreSQL, manifeste ni déploiement n'a été exécuté ; aucun fichier de données bibliographiques existant modifié. La nouvelle file peut être publiée avec la documentation, puis servir au prochain lot réel. La projection et le dump 363 restent la référence de données.
