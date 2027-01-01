# Checkpoint 334 — journal du lot domaines

- Base Git : 779b677ff83e73534ef8f2228137f842bd8ceb0b (main 333). Le fichier de projection publique 333 sauvegardé à part est contrôlé par SHA-256 `f1bef812cfdc7c27a2272389045967a8831c978e7d62cc507fe48f58da1278e7` avant génération.
- Revue individuelle des 512 sujets NULL ; sources institutionnelles ou éditeurs pour les titres/volumes non explicites, décisions et sources dans le générateur et CSV.
- Génération depuis la racine : `python scripts/review/subjects_334.py tmp/334-subjects/catalogue-333.json data/review/domaines-334.csv`. Premier résultat 159 lignes, SHA canonique `fc6ad463d4af238c86d1e292e943bb0f798572174ebb761c67374e9d322c0351`. Revue des libellés, distinction calcul intégral / différentiel pour 2454 et modèles aléatoires sans processus explicite pour 975 ; régénération réussie, SHA `607baa443494b300dd24e8af44f6225efe583ae0c61f6a8f0e307a6d92bb0dbe`. Les fichiers SQL et le pilote de test sont enregistrés avant exécution.

- Ajout final de 725, 1086, 523 après vérification universitaire/éditeur/NIST (sources explicites dans CSV). Régénération : 162 lignes, SHA canonique `6645528510b66f29ca37234bd1feb5e1550ff7227f36a4afab4275f8dbfb7946`.
- 2027-01-01 15:02:18 UTC — `bash scripts/bash/restore_334_subjects_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/bib-334-subjects/tmp/334-subjects/pg-test` started, base 779b677ff83e73534ef8f2228137f842bd8ceb0b.
- Success: 162 subjects; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph 128 pairs/depth 6, 4 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 15:02:38 UTC — validation exit 0. Reports retained in isolated scratch.
