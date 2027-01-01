# Revue ISBN 366

Base réelle : archive checkpoint 365, restaurée et vérifiée ; manifeste commit `5de46c0588d555a5b077abde1158eb5ad24da710`. Projection 365 SHA-256 `eddbc4b967d54fc6f2cf535f5bd55a3db27e99da7de025b4f672a7e954b001b2`.

Les 55 premières identités à préciser de la file 365, triées par priorité puis identifiant numérique, ont été relues : 32 p2 et 23 p4. Deux ISBN imprimés retenus et 53 réserves concrètes, sans modification des autres champs. Voir `data/review/editions-366.csv`, `data/review/isbn-review-366.csv`, `data/review/isbn-queue-366.csv`.

- 1149 Jacques Baranger, *Introduction à l'analyse numérique*, ISBN 9782705658557. Le PDF Lyon 2010 identifie expressément le titre et la cote 518.07 BAR de la BU ; la forme physique exclut l'ISBN numérique 9782705674366. Éditeur Hermann, librairie et catalogues universitaires attestent le même ISBN imprimé malgré des dates divergentes 1977/1997 et un catalogue au nom d'éditeur divergent. Aucune autre manifestation imprimée exactement sous ce titre avec un identifiant différent trouvée. *Analyse numérique* 488/2407 est un autre titre. Aucun choix d'année, d'édition ni d'imprimeur.
- 1321 Patrice Tauvel, *Algèbre*, ISBN 9782100494125. PDF Lyon 2010 cote 512 TAU, ligne distincte sous le même auteur après *Mathématiques générales*, nomme explicitement *Algèbre (2ème édition)*. Les catalogues physiques Biskra, Chlef et le libraire Mollat attestent le même ISBN de la deuxième édition Dunod. Notice 2300 générique ne précise pas d'édition, aucune équivalence ISBN attribuée ; la citation Lyon précise permet de retenir 1321 sans transfert. Année et libellé original « 2 » inchangés.
- Les deux éditeurs initialement NULL restent NULL. Le garde distingue exactement ces deux NULL et compare l'éditeur avec EXCEPT ; une édition arbitraire ou un ISBN équivalent existant n'est pas ajouté.
- Les autres volumes physiques sans édition ni support précisément identifiable ne sont pas assimilés aux notices déjà dotées d'ISBN. Les documents Patrois sont des articles, polycopiés, cours, manuscrits ou notes particulières ; ils ne reçoivent pas l'ISBN d'un ouvrage traitant du même sujet. L'ancien lien Bernstein reste indisponible.

Résultat : 739 ISBN présents / 1 581 absents, 2 320 notices, 3 221 citations, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL. File : 1 387 réserves concrètes, 194 identités à préciser (18 p4, 176 p5). Aucune mention historique ni A_REVOIR. L'examen des identités restantes doit se poursuivre.

## Reproduction et contrôle

- `python scripts/review/inspect_isbn_366.py`
- `python scripts/review/isbn_queue_366.py ../catalogue365-reviewed.json`
- `python scripts/review/build_metadata_366.py`
- `python scripts/review/metadata_366.py ../catalogue365-reviewed.json data/review/editions-366.csv`
- `python scripts/review/build_metadata_366.py finalize`
- `bash scripts/bash/restore_366_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg366-metadata-review-final`

CSV SHA-256 canonique `4af9510591a2a97220bcb8371365c7ce06f5709001929e369f3f46eec0fc1b8f`. PostgreSQL 17.12 restauré sur instance isolée : preview/application/annulation/rejeu, deux ISBN exacts, six refus attendus dont altération éditeur NULL et variante ISBN10, tous champs non concernés inchangés ; 21 empreintes protégées, 23 retrouvées après annulation, graphe 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle. Exit 0. Aucun export, push, déploiement ou contrôle live exécuté dans cette copie.
