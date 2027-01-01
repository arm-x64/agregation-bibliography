# Complétion des ISBN — checkpoint 358

## Périmètre et méthode

55 mentions historiques `4_DATE/MENTION_HISTORIQUE_A_RELIRE` (IDs 23–1848), deux cohortes indépendantes 35 + 20. Les passages historiques précis et les sources originales ont été relus avant décision. Les métadonnées déjà déduites d'une édition originale ne constituent pas une preuve de forme matérielle. Les anciens refus sont maintenus sauf preuve discriminante nouvelle. Les 51 réserves sont documentées individuellement dans `data/review/isbn-review-358.csv`.

## Quatre ajouts seulement

| Notice | ISBN | Justification |
| --- | --- | --- |
| 1087 | 9782807360822 | Rombaldi, *Mathématiques pour l'agrégation externe – Analyse*, De Boeck 1re éd. 2024. Le lien original 5livres `https://amzn.to/49chAuW` renvoie HTTP 301 vers `/dp/2807360823`, ISBN10 exact équivalent à celui de l'éditeur papier ; version numérique distincte. La notice 437 générique reste séparée. |
| 1088 | 9782807361669 | Appel, *Mathématiques pour l'agrégation externe – Probabilités*, De Boeck 1re éd. 2024. Lien original 5livres `https://amzn.to/47OXGDQ` renvoie `/dp/2807361668`, ISBN10 exact, et éditeur confirme papier vs numérique. Notice 429 générique préservée. |
| 1457 | 9782100700936 | Queffélec/Zuily, *Analyse pour l'agrégation*, Dunod 4e éd. 2013, explicitement dans plusieurs citations. Le lien NewMegaMaths sur les auteurs suivi du titre 4e éd. 2013 `https://amzn.to/3YhFcpM` renvoie `/dp/2100700936`, ISBN10 exact ; Saïda et Laghouat confirment l'imprimé. |
| 1843 | 9782100499816 | Wolper, *Introduction à la calculabilité*, source Naereen précise dernière édition 2006, Hachette explicitement papier 3e 2006, EAN numérique vide, auteur et institution corroborent ISBN exact. Aucun autre ISBN de cette édition identifié ; aucun équivalent. |

Le script `scripts/review/check_isbn_358_redirects.sh` reproduit les observations de redirection HTTP par HEAD sans visiter la destination marchande, sans enregistrer paramètres de suivi. Les raccourcis publics ont pu être résolus avec `curl -I` alors que les outils web échouaient auparavant. Cette nouvelle preuve justifie la levée de trois anciennes réserves. Les liens établissent un identifiant bibliographique de recommandation et non un achat ou un exemplaire personnel. La quatrième redirection `https://amzn.to/3JOTPi9` mène à `/dp/280733220X`, 9782807332201 déjà porté par 1686 ; **1091 reste HOLD**, 1022 également. Aucun ISBN transféré ni fusion.

Exemples supplémentaires de réserves : 28/97/159 formats distincts, 232/233/247 articles, 367 numéro de revue non prouvé imprimé, 440 rapport, 1448 deux ISBN d'imprints 1996, 1465/3018 doublons bibliographiques, 1486/3003 même ISBN, 1526 contradiction édition, 1640 ISBN déjà affecté, 1775 source libre en ligne vs éditions commerciales, 1848 plusieurs éditions régionales. Aucun champ d'année, numéro d'édition, titre, crédit, domaine, source, stock ou relation n'a été changé. Les motifs et sources exacts figurent au CSV de revue.

## Résultat et vérifications

Base publiée 357 `1f13d7da4436e4609342d14d05490633583b5a08`, projection dérivée du 356 et des trois ajouts 357, SHA-256 `f122ff8b83db5ab9be0aef0b5dd9a75bcc8425862d0f2bc98db4c3ed27cd670b`. Dump 357 restauré indépendamment avant application. SHA-256 canonique du lot `7a3c841c2cc34d2e24ef632c59d4718efc4972035278a8bdc000cd3e5b486338`.

- 2 320 notices, 3 221 liens sources, 724 ISBN renseignés et 1 596 absents. 64 domaines, 1 328 années et 1 960 éditions non renseignés, inchangés.
- 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle.
- Sur les 1 717 lignes initiales : 121 ajouts cumulés, 963 réserves concrètes, 384 mentions historiques à relire (82 priorité4, 302 priorité5), zéro référence `A_REVOIR`, 249 identités à préciser. Ne pas répéter les réserves sans preuve nouvelle.
- PostgreSQL 17.12 : archive 357 SHA valide, prévisualisation sans écriture ; cinq refus attendus (identité/provenance, collision ISBN-10 équivalente, annulation prématurée, répétition, modification manuelle). Le véritable point d'entrée de migration/restauration est exercé. Voir `logs/metadata/358_metadata_execution.md` pour le résultat final : premier essai interrompu sur contrôle du code de sortie, générateur corrigé (psql doit retourner 3 lors des refus attendus), second essai application exacte, 21 empreintes protégées, annulation avec 23 empreintes identiques à la base, réapplication identique (exit 0).

Aucune publication distante, export, modification du site ni de ses données personnelles n'est exécutée par cette revue indépendante ; le déploiement 358 reste hors périmètre de la validation.
