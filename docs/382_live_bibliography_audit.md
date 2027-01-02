# Passe B12 — Comparaison des bibliographies publiques avec leurs archives

Base 381 : 2 320 notices, 792 ISBN, 1 528 réserves, projection SHA-256 `5f340df49783653cffe4887862e80f331c1a9df212431613a2dc53dc3269233b`. Toutes les 1 828 citations des réserves sont réparties entre 42 des 44 CSV originaux. Les deux CSV sans réserve demeurent dans l'inventaire.

Le script `scripts/review/audit_382_live_sources.py` inventorie les 44 sources, compare les ancres textuelles et leurs URL sans paramètres avec les HTML/XHTML préservés, et recherche des ISBN valides absents des HTML/CSV originaux dans un contexte de titre et auteur associé à une citation de cette source. Les pages HTML publiques seulement sont demandées, une fois chacune, sans suivre les liens vers un livre ou télécharger les documents liés. Les archives fixes (5 captures historiques et 8 documents ou sources fixes) et la plateforme restreinte ne sont pas redemandées. Les désaccords de source n'autorisent aucune attribution par voisinage.

## Observations

- 30 URL de pages publiques tentées, 17 HTTP 200, 9 HTTP 404, 3 HTTP 503, un délai dépassé. Ces états concernent strictement l'URL demandée : une page rendue en JavaScript ou une URL devenue obsolète peut ne pas révéler toutes les données. Aucun contournement ni nouvelle tentative systématique. L'inventaire conserve les résultats individuels.
- La liste agreg-maths.fr/livres contient 453 ancres, comme l'archive, et trois ancres différentes; aucun nouvel ISBN contextuel ni lien de manifestation exact. Skyost 81 ancres, CY LibGuides 127, Thiéry 98, archives IREMS et Zindy consultables : aucun nouveau discriminateur exact.
- Sept candidats numériques nouvellement relevés en contexte sur les-livres.net, sans preuve suffisante de manifestation dans ce contexte : tous les sept ISBN sont **déjà occupés** dans la projection 381 (IDs candidats 1989, 1990, 1992, 1994, 1996, 1997, 1999). Aucun transfert, dédoublonnage ou modification.
- Les documents fixes déjà examinés dans A1/B11, les captures historiques déjà revues, les échecs HTTP et les pages ne retournant que peu de contenu sont des limites explicites, non des preuves d'absence d'ISBN.

**Résultat B12 : zéro nouvel ISBN sûr.** Le résultat A12 est indépendant. Aucun changement de métadonnée, stock, citation ou graphe dans cette passe. Les résultats d'exécution et le tableau de couverture sont sous `logs/metadata/382_live_sources_coverage.tsv` et `382_live_sources_candidates.tsv`.
