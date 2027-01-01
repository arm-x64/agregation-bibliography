# B8 execution journal

- 2027-01-01T23:20:43Z — python3 -B scripts/review/inspect_378_discriminators.py ../bib-377 ../catalogue377-root.json; local read-only audit, exit 0. Output 378_discriminator_screen.txt/tsv; baseline main 960ff13f7aa34e086e7d5de791be006ff04a827b. No writes to catalogue.
- 2027-01-01T23:20:54Z — python3 -B scripts/review/review_378_discriminators.py; local read-only review exit 0, output 378_qualifier_review.txt. Repaired row indices excluded from direct qualifier review due potential numbering mismatch.
- 2027-01-01T23:21:05Z — python3 -B scripts/review/review_378_volume_subtitle.py; local read-only review exit 0, remaining volume/subtitle qualifiers in 378_volume_subtitle.txt.
- 2027-01-01T23:21:50Z — python3 -B scripts/review/check_378_original_context.py ../bib-377; local archived bibliographies, exit 0. Original title/edition context in 378_original_context.txt. No new ISBN attribution.
- 2027-01-01T23:22:27Z — python3 -B scripts/review/check_378_original_context_pdf.py ../bib-377; local archived bibliography, corrected PDF path, exit 0. Output 378_original_context_pdf.txt.
- 2027-01-01T23:23:12Z — python3 -B scripts/review/check_378_new_authority.py ../catalogue377-root.json; read-only Sudoc metadata and catalogue collision, exit 0. Output 378_new_authority.txt.
92948688677fcbfba8ba1e6924a8cfcaa626a58af7ee0735b9ce5ca590891c7b  logs/metadata/378_discriminator_screen.tsv
4ffb63ae0138acb45f4305cda3497cb03ce2c63bf1928e4d7fa9a9fc2adab05d  logs/metadata/378_qualifier_review.txt
1f1115903a28a2ec054c94de897a5348fc7f9e4bbb248956dc3864b706c3b10e  logs/metadata/378_volume_subtitle.txt
01759543326078103a247f5bffdd101e6272883072e805054c89d82644ba27fd  logs/metadata/378_original_context.txt
add84c078eb593219f3c569ce0327d3337f1d87e6d0e397cdb37a9a05ed85e6d  logs/metadata/378_original_context_pdf.txt
8ad5a39877e6a5041109463c6f4cb9301608b2db07c1be0cb7d02d5a34ece5ba  logs/metadata/378_new_authority.txt
- 2027-01-01 23:23:40 UTC — recherche bibliographique ciblée moteur web: Tauvel 2007/2e, Ramis Dunod 1998, Lelong-Ferrand A-A; sources et conclusions dans le rapport B8. Résultat zéro, confirmation indépendante du 318 A8; aucune requête répétée sur les autres réserves.
- 2027-01-01 23:23:57 UTC — trimmed trailing whitespace in two copied B8 context reports for git diff --check; exact raw copies and original hashes remain in audit workspace.
