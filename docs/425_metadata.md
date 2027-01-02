# Checkpoint 425 — année de publication établie par lien original

Base : catalogue 424, commit final `a4cd2f88b99bb8d15bf2bf159c1112842678ca1f`.

Le filtre reproductible `scripts/review/screen_425_french.py` reprend la cohorte française de 421 et exclut les décisions individuelles antérieures ainsi que les champs désormais renseignés. Les 450 champs restants constituent une présélection, sans preuve collective.

La notice 1730, L’Oral à l’agrégation de mathématiques de Lucas Isenmann et Timothée Pecatte, provient d’une unique référence Naereen, ligne 3. L'annotation de la page 2 du PDF original, contrôlée par `scripts/review/check_425_source_annotation.py`, désigne précisément l’ancienne fiche Ellipses et son ISBN 9782340035270. La fiche de cet identifiant indique la parution en 2019; le catalogue institutionnel de l’IREM Strasbourg confirme exactement l’année, le titre, les auteurs et le même identifiant. La deuxième édition de 2024 constitue une manifestation distincte. Ajout de 2019 seulement, sans choix arbitraire d’ordinal et sans transfert de l’ISBN de 1946, ni fusion. La source originale et sa citation restent intactes.

Les vérifications ciblées des titres de Perrin, Debeaumarché, Gonnord/Tosel, Pommellet, Calais, Bories-Longuet, Allaire/Kaber, Frenkel, Choquet, Hauchecorne et Peyré, ainsi que l'ordinal de la notice 1730, n'ont pas fourni de preuve suffisante d'édition ou de tirage exact. Les références et motifs sont consignés individuellement dans `data/review/date-edition-review-425.tsv`. Le premier essai d'extraction des annotations a rencontré un octet non UTF-8 dans la sortie de pdfinfo; l’échec est consigné séparément, puis la lecture a été corrigée en préservant le PDF et l'annotation ASCII. La cohorte complémentaire indépendante de 30 ISBN Ellipses n'a fourni aucun ordinal national supplémentaire.

Une année renseignée dans un champ NULL. Totaux **1 265 années, 622 éditions, 796 ISBN**. La file conserve 3288 clés : 2650 A_REVOIR, 58 HOLD_DATE, 45 HOLD_EDITION et 535 ajouts cumulés. Aucun changement de titre, d’auteur, d’éditeur, de volume, de sujet, de valeur préexistante, d’ISBN, de citation, de stock ou de dépendance.

## Vérification

Aperçu, application, annulation et rejeu testés sur un cluster PostgreSQL 17.12 isolé (port 55543). Empreintes du CSV et de la file dans `logs/metadata/425_queue_check.txt` et canonique dans `logs/metadata/425_generation.txt`. Aucune publication distante par cet agent.
