# Checkpoint 335 — journal du lot domaines

- Base Git : 253c70fa8d2cbba45faec0ade2e93de7be017bfa (main 334). Projection publique 334 sauvegardée à part et contrôlée SHA-256 .
- Revue individuelle des 350 sujets NULL ; sources institutionnelles ou éditeurs pour les titres/volumes non explicites, décisions et sources dans le générateur et CSV. Les ouvrages transversaux sans matière dominante ne reçoivent pas de classement arbitraire.
- Génération depuis la racine : 100 9277a5cdd9b4e1b059f2f063b9a5e41cd8010851d62d4a9faba677924586f8a3
ISBN absents : 79
1 Théorie des nombres
7 Algèbre; théorie de Galois
1 Algèbre; calcul formel
2 Algèbre; formes quadratiques
1 Géométrie algébrique; algèbre commutative
2 Algèbre; géométrie
4 Algèbre
1 Théorie des groupes
1 Algèbre linéaire
1 Algèbre linéaire; annales
4 Algèbre; analyse
1 Algèbre; théorie des nombres; géométrie
1 Algèbre; théorie des nombres; géométrie; probabilités
2 Algèbre; analyse; géométrie
2 Analyse; probabilités; algèbre; géométrie
4 Analyse
1 Analyse; analyse complexe; calcul différentiel; analyse de Fourier
1 Analyse; suites et séries
3 Analyse réelle; analyse complexe
3 Analyse complexe
1 Analyse fonctionnelle; analyse complexe
1 Analyse fonctionnelle
1 Analyse fonctionnelle; théorie spectrale
1 Analyse fonctionnelle; inégalités
1 Analyse; fonctions spéciales
1 Analyse; analyse de Fourier; analyse fonctionnelle
2 Analyse; théorie des distributions; analyse de Fourier
4 Analyse numérique
1 Analyse numérique; équations aux dérivées partielles
2 Analyse numérique; modélisation mathématique
3 Modélisation mathématique
2 Probabilités; grandes déviations
2 Statistique
1 Probabilités; fiabilité
2 Systèmes dynamiques
1 Mathématiques discrètes; analyse
5 Mathématiques; informatique
2 Informatique > Informatique théorique
2 Informatique > Complexité
3 Informatique > Algorithmique
2 Informatique > Langages de programmation
1 Informatique > Décidabilité et calculabilité
1 Informatique > Bio-informatique
1 Mathématiques discrètes; automates
2 Calcul formel; analyse numérique
1 Géométrie
2 Mathématiques appliquées; physique mathématique
2 Équations aux dérivées partielles; physique mathématique
2 Analyse; méthodes asymptotiques et perturbations
2 Histoire des mathématiques
1 Biologie mathématique
1 Théorie de l'information
1 Théorie ergodique; théorie de l'information. Premier résultat 92 lignes, SHA canonique cdd755f4d45c6ebd4d499baeeb2e6bbb73b8e3e4e3d209d010745643bb836227 ; revue de libellés, ajout de 6 décisions corroborées, 98 lignes SHA 4ad99b973e0bdcbf44668fdd2c13b2127522b82f2a3d6c49a24b5b499693a596, et ajout de deux notices préalablement suspendues avec corroboration ISBN/contenu (545,650).
- Première commande de préparation finale interrompue (code 2, apostrophe dans une chaîne shell) avant génération ou test ; correction de la citation puis régénération à 2027-01-01 15:28:43 UTC : 100 lignes, SHA canonique 9277a5cdd9b4e1b059f2f063b9a5e41cd8010851d62d4a9faba677924586f8a3. Les fichiers SQL et le pilote de test sont enregistrés avant exécution.
- 2027-01-01 15:28:43 UTC — `bash scripts/bash/restore_335_subjects_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/bib-335-subjects/tmp/335-subjects/pg-test` started, base 253c70fa8d2cbba45faec0ade2e93de7be017bfa.
- Success: 100 subjects; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph 153 pairs/depth 6, 4 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 15:28:59 UTC — validation exit 0. Reports retained in isolated scratch.

- Précision sur la génération finale et le journal : lors de la rédaction initiale du journal, un here-document non protégé a interprété deux séquences entre accents graves. La première (SHA-256) a déclenché une erreur « command not found », et la deuxième a exécuté de nouveau le générateur sauvegardé (résultat reproduit identique, 100 lignes). Commande exacte : `python scripts/review/subjects_335.py tmp/335-subjects/catalogue-334.json data/review/domaines-335.csv`. Base SHA-256 : `0bc8e08269144026429e44183279e74db0f2d8705d6cf510dcaff46cae59f346`. Le pilote a été lancé ensuite sur la base de test uniquement.

- Revue croisée : 1907–1910 retirés car le titre de série Algèbre-Analyse ne prouve pas les deux matières pour chacun des quatre tomes. Régénération avec la même commande, 96 lignes, SHA canonique ee3040747c019795cfc06fb7ed07303bd505bdd97adc0590fe6b140294a9e73c ; tous les seuils et le rapport adaptés. Relance dans un nouveau cluster isolé.
- 2027-01-01 15:29:45 UTC — `bash scripts/bash/restore_335_subjects_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/bib-335-subjects/tmp/335-subjects/pg-test-final` started, base 253c70fa8d2cbba45faec0ade2e93de7be017bfa.
- Success: 96 subjects; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph 153 pairs/depth 6, 4 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 15:30:04 UTC — validation exit 0. Reports retained in isolated scratch.
