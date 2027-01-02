# Checkpoint 420 — datation d’un document académique vérifié

Base : catalogue 419, commit final `01d575385bdeaf0484607dd4c79a763f65106e58`. Une année renseignée, exclusivement dans un champ NULL. Totaux **1 262 années, 603 éditions, 796 ISBN**.

Le filtre `scripts/review/screen_420_academic.py` examine les références académiques hors ISBN et non encore datées (Patrois, Dadoun, Thiéry, Lamboley). Le résultat intégral figure dans `logs/metadata/420_academic_candidates.txt`. La cohorte complémentaire d’éditeurs français examinée indépendamment par l’agent principal (31 notices Ellipses) n’a fourni aucun ordinal supplémentaire. On ne déduit jamais une date de publication d’une création PDF ou d’une capture Internet Archive.

## Notice 2125 : Questions agrégation, Olivier Debarre et Yves Laszlo

Le site académique de l’auteur, https://perso.imj-prg.fr/olivier-debarre/enseignement-teaching/, indique explicitement 2004 dans sa rubrique « Préparation à l’agrégation », entrée Exercices avec Y. Laszlo, et fournit le PDF original. Le script `scripts/review/check_420_debarre.py` contrôle l’identité du document actuellement fourni avec le SHA-256 de la référence originale Patrois row34, conservé dans `data/review/metadata/070_linked_documents.md` : **e9d8d32acc3d4dda57e9451300a9a74f2311e55bb8d3a7134c92b6dc079254f1**. La correspondance exacte des octets est confirmée (HTTP200). L’année 2004 est celle de cette version académique explicitement datée par l’auteur, non une édition commerciale. Aucun ISBN ou ordinal n’est inféré.

## Incertitudes préservées

- 2122 et 2155 : les fichiers actuels du site auteur sont également annoncés 2004, mais leurs SHA-256 diffèrent des fichiers historiques des audits 070/071. Les liens Patrois directs renvoient HTTP503; impossible de garantir l’identité du texte original. Les années restent NULL.
- 1103 : l’ancien lien ENS figurant dans le HTML original de Toulouse redirige toujours vers un PDF (HTTP200), mais il diffère de la version actuelle annoncée 2004. Le script `scripts/review/compare_420_author_versions.py` compare l’intégralité du texte extrait après normalisation Unicode NFKC et suppression des espaces. Les longueurs et SHA diffèrent (40230 et 40427 caractères). Pas de date attribuée; aucune fusion avec 2155.
- L’agent principal a examiné 2101 Conze et 2166 Perrin : seules des pages d’enseignement ou de conférence datées ont été retrouvées, impossibilité de vérifier l’identité du document original (HTTP503 et expiration). Aucune nouvelle attribution.

Les preuves et réserves individualisées sont enregistrées dans `data/review/date-edition-decisions-420.csv` et `data/review/date-edition-review-420.tsv`, et les vérifications reproductibles dans `logs/metadata/420_debarre_hashes.txt`, `420_toulouse_link.txt` et `420_author_version_compare.txt`. Aucun champ d’édition, ISBN, titre, auteur, éditeur, volume, sujet, citation ou stock modifié. Les 64 sujets NULL restent inchangés. La file conserve toutes ses 3288 clés : 2672 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION, 513 ajouts cumulés.

## Vérification

Le SQL réversible protège l’identité et les données non ciblées; le test négatif vise la notice 2125 dont l’ISBN NULL devient une valeur non concordante. Les contrôles sont exécutés dans PostgreSQL 17.12 restauré en cluster isolé. Empreintes du CSV et de la file dans `logs/metadata/420_queue_check.txt`, empreinte canonique dans `logs/metadata/420_generation.txt`. Aucun export, aucune publication distante, ni déploiement par cet agent.

Validation PostgreSQL 17.12 réussie : aperçu, six refus attendus, application, annulation et rejeu, 21+23 empreintes concordantes, 2320 ouvrages, 3221 sources, 107 arêtes, 267 couples accessibles, aucun cycle. Le journal `logs/metadata/420_metadata_test.txt` se termine par « all standalone validations passed », exit 0. Le filtre a produit 30 lignes.
