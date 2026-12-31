# Metadata 021: identify edition by following the original citation

Base: fcc5983e29382f66bb9032f377df7b28dfa4104a.

## 403 — Tout-en-un MP/MP* MPI/MPI*

The sole original citation is the Agreg-maths CSV row with Claude Deschamps, François Moulin, et al. The corresponding [book page](https://agreg-maths.fr/livres/403) lists one citing development version. [The development](https://agreg-maths.fr/developpements/916) links its tchen version to that precise book record and to a [PDF](https://agreg-maths.fr/uploads/dvpts/4898#page=1) dated 16 May 2024. The first bibliography entry specifies Dunod, 2022. This rules out the 2025 seventh edition, which could not be determined from the shortened title alone. [BnF's grouped catalogue result](https://catalogue.bnf.fr/affiner.do?afficheRegroup=false&critereRecherche=&index=TOUS3&listeAffinages=FacDis_322&motRecherche=&nbResultParPage=100&numNotice=34250745&triResultParPage=5&trouveDansFiltre=NoticePUB&typeNotice=C) confirms the 6th edition, with Claude Deschamps, François Moulin and Yoann Gentric as directors. Exact-title, sixth-edition records give the full list of contributors: [print ISBN listing](https://www.chasse-aux-livres.fr/prix/2100841211/maths-tout-en-un-mp-mp-mpi-mpi-6e-ed-9782100841219), [second listing](https://www.abebooks.fr/9782100841219/Maths-Tout-en-un-MPMP-MPIMPI-6e-%C3%A9d-2100841211/plp).

- Before: publisher, year, edition, ISBN all null; two director credits, partial list.
- After: Dunod, 2022, 6e édition. Add Emmanuel Delsinne, François Lussier, Chloé Mullaert, Serge Nicolas, Jean Nougayrède, Claire Tête in listed order. Keep the two existing director credits as preserved relationships, in accordance with the preceding roster convention. Gentric is a director, not added as an author. Record roles here because the data model has no contributor-role field. Clear the partial-author flag.
- Format remains unspecified: the originating development does not identify a physical or digital copy. Leave ISBN null. The printed ISBN used to corroborate the roster is not assigned. No merge or alteration to existing source or stock.

## 20 — Barreira role clarification (no data change)

The [BnF Valls bibliography](https://catalogue.bnf.fr/rechercher.do?index=AUT3&numNotice=15595855), entry 4 (notice cb425104107), identifies Barreira as text author of the 2011 French course and Barreira and Clàudia Valls as its translators. Entry 6 names both as authors of the distinct exercises work. The previous batch 234 correctly retained Barreira alone on 20; the translator-role question is resolved without a new author link. ISBN remains unspecified by format.

## Execution

Read-only diagnostic `sql/diagnostics/inspect_metadata_403.sql` established the original source and existing authorities. Migration 235 preview rolled back; application, global validation and metadata audit all passed in isolated PostgreSQL 17. 5 new author identities, 6 new relationships. 2310 book records, 3082 raw rows, 3211 citation links, 564 stock rows, 1167 authors and 3635 book-author links. 9 explicitly partial rosters remain. No changes to the archive.
