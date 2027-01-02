
2027-01-02T00:31:31Z — audit live sources B12, command: python3 -B scripts/review/audit_382_live_sources.py ../bib-381 ../catalogue381-root.json ; test/read only, exit 1.

2027-01-02T00:32:11Z — audit live sources B12, corrected source count (44 CSV, 42 with holds), command: python3 -B scripts/review/audit_382_live_sources.py ../bib-381 ../catalogue381-root.json ; test/read only, exit 0.
- Première exécution : échec avant toute requête (44 CSV globaux et non 42 ; correction de l'assertion, 42 ont effectivement des réserves). Sortie conservée dans 382_live_sources_stdout.txt.
- Deuxième exécution : succès, 44 sources inventoriées, 1 828 références, 1 528 réserves, 792 ISBN occupés. Sept rapprochements ISBN, tous occupés, aucun lien exact inédit. Répartition HTTP et archives dans le TSV. Aucun nouveau candidat accepté.
