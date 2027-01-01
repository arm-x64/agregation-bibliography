# Revue ISBN 367 — documentaire seulement

Le catalogue reste au checkpoint 366 (manifeste `034c46e161540f5b58d882feade93bef80def368`, projection SHA-256 `4a74eb318c5196417df7855dd97ba5bd8c221e0ff7ab1306052281bf7a317f33`).

55 identités examinées, tri (priorité, identifiant) dans la file 366 : 18 priorité4, 37 priorité5. Aucune manifestation suffisamment établie pour ajouter un ISBN. Les 55 réserves individualisées sont documentées dans `data/review/isbn-review-367.csv` et la nouvelle file `data/review/isbn-queue-367.csv`.

- 10 documents académiques Patrois (cours, article, mémoire, exposé, note), identifiés par la source originale et les audits 071 ; ne pas leur attribuer les ISBN de livres portant un titre ou un sujet voisin.
- Trois sujets de concours cités dans NewMegaMaths (1963, 2009, 1990), vérifiés dans le texte original ; cinq polycopiés Lamboley, identifiés dans l'audit 077.
- Les autres références génériques ne précisent pas la manifestation : éditions, reliures, série ou volume, support et parfois crédit incomplet. Roseau a une publication Masson et une autre attestation universitaire de 1976 ; Smart a deux ISBN de reliures différentes ; Tauvel *Géométrie* ne précise pas l'édition.
- FGN 397 cite explicitement la nouvelle édition vol3 mais le même ISBN est déjà utilisé par la notice 1008 ; aucune copie. Les références Agregmaster concernent souvent les séries entières et ne permettent pas d'identifier un seul ISBN.

Validation : `python scripts/review/inspect_isbn_367.py`, `python scripts/review/check_isbn_367_sources.py`, `python scripts/review/isbn_queue_367.py ../catalogue366-reviewed.json`, exit 0. Le script contrôle le SHA de la projection et la partition exhaustive des 1 717 lignes de suivi ; il interdit explicitement tout ajout dans ce lot. Les 739 ISBN présents et 1 581 absents, ainsi que toutes les données du catalogue, restent inchangés. Aucun SQL, nouveau dump, export, test PostgreSQL ni déploiement n'est requis pour cette revue documentaire ; aucun push exécuté dans la copie isolée.

La nouvelle file compte 1 442 réserves concrètes et 139 identités à préciser (toutes priorité5). Pas de ligne A_REVOIR ni mention historique à relire. La boucle doit continuer sur les identités restantes.
