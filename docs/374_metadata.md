# Checkpoint 374 : dix ISBN confirmés par nouveaux témoins bibliographiques

Base : manifeste 373 `40a26bdc0e9c973e158cc1d3bc91110732ce2403`, projection SHA-256 `6b7ff6efaf859097bb43dffa4aecdd87395bb2085676e759530404e939029092`. La passe A4 présélectionne 1 136 réserves sans date, dont 106 lacunes de preuve et 98 motifs examinés séparément du groupe B4. Les deux passes sont positives ; la clôture par deux passes distinctes sans apport n'est donc pas atteinte.

| Notice | ISBN13 | Discriminant |
|---:|---|---|
| 200 | 9782841800100 | Floyd/Beigel, Sudoc 00362966X et BnF exact ouvrage français 1995, corrigé indépendamment du numéro institutionnel malformé |
| 209 | 9780805380088 | Moret/Shapiro, BnF et Sudoc 021630828, seul volume publié documenté par OBNB et auteur |
| 216 | 9782225846151 | Wilhelm/Maurer, Sudoc 003470466 et BnF exact traduction imprimée Masson 1994 |
| 713 | 9782254850709 | Hammad/Taranco, BnF et Sudoc 000845272 exact Cujas 1985 ; ancien identifiant invalide conservé, deux autres PPN incohérents de titres distincts documentés |
| 766 | 9782130375609 | Lehmann/Sacré, Sudoc 000713031 et BnF exact PUF 1982, source physique jury et institution |
| 1210 | 9782705614300 | Sudoc 002329360 Hermann 1991/1997 même ISBN, fonds Lyon 2010 imprimé ; eISBN distinct |
| 1222 | 9782705614393 | Fresnel, inventaire physique Lyon 2010, Sudoc 008139296 ancien 1997 ; nouvelle édition 2011 postérieure |
| 2257 | 9782100014705 | Sudoc 003467813 et Dunod exact tome1, réimpressions même ISBN |
| 2282 | 9782748349658 | Sudoc 138986088 et métadonnées éditeur exact Mercier Publibook 2009 |
| 2324 | 9782701121284 | Sudoc 004364775 et BnF, coédition Belin/Espaces34 sur même notice physique, EAN national |

Preuves complètes dans `data/review/editions-374.csv`, rapport A4 `docs/374_evidence_audit.md` et rapport B4 indépendant. Ces identifiants sont propres aux manifestations précisément attestées ; aucune date d'exemplaire, édition, volume, auteur, éditeur, support, discipline, source ou stock n'est inventé/modifié. Le contrôle ISBN10/13 couvre la totalité du catalogue.

Avant : 762 ISBN renseignés et 1 558 NULL. Après : 772 et 1 548. 2 320 notices, 3 221 liens sources, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL et graphe 107 dépendances/267 couples/absence de cycle inchangés. Le registre conserve les motifs antérieurs : dix seules modifications ciblées de HOLD_CONCRET à AJOUT_374, 1 707 lignes inchangées.

## Reproduction

`python scripts/review/build_metadata_374.py`; `python scripts/review/metadata_374.py ../catalogue373-reviewed.json data/review/editions-374.csv`; `python scripts/review/isbn_queue_374.py ../catalogue373-reviewed.json`; `python scripts/review/check_isbn_374_queue.py`; `python scripts/review/build_metadata_374.py finalize`. SHA canonique (lignes triées, colonnes tabulées) : `7488d064f54029f4e43f41f93131bc67019d6def253039f5a725c764eb7de3dc`. Génération et contrôle du registre exit0. Le script autonome PostgreSQL17.12 restaure le dump 373 propre, vérifie prévisualisation, application, refus attendus, annulation et réapplication, compare les 21 empreintes protégées et les 23 empreintes au retour. Voir le journal d'exécution associé pour le résultat. Aucun export ni déploiement par cet agent ; publication et validation publique séparées.
