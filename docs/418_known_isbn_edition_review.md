# Checkpoint 418: exact ISBN edition review

The independent exact-ISBN query covered 16 Masson titles (IDs 447, 525, 567, 568, 580, 666, 682, 683, 776, 790, 791, 827, 859, 864, 865, 918) with 16 successful ISBN-to-PPN lookups. The raw UNIMARC responses are summarized in [the national-record log](../logs/metadata/418_known_isbn_sources.txt). No explicit 205 edition statement occurs in these records. Volume numerals are not edition ordinals, and a later printing does not establish an ordinal for the earlier manifestation.

- 859, Ramis/Deschamps/Odoux, volume 2: [Sudoc](https://www.sudoc.fr/000289310.xml) indicates 1979 and subsequent 1987–1997 printings; secondary sources disagree on edition numbers. Preserve the existing publication year and blank edition.
- 864/865, Ramis/Deschamps/Odoux, analysis exercises volumes 1 and 2: [Sudoc volume 2](https://www.sudoc.fr/021625565.xml) and [the multivolume record](https://www.sudoc.fr/001052616.xml) distinguish early manifestations and later printings. No ordinal assigned.
- 666, 682 and 790: records mention later printings only. 791 additionally has a collective record, so do not transfer a volume number or other contributors.
- 1075: [Princeton](https://press.princeton.edu/books/hardcover/9780691113876/functional-analysis) describes the fourth volume and exact 2011 publication, not a fourth edition. No new edition.
- 2817: [Cambridge](https://www.cambridge.org/core/books/concepts-in-programming-languages/1C05841AB47B49D12C7FC48D1022F11E) distinguishes print and digital issue dates but does not state an ordinal. 452 (Allouche/Shallit), 932 (Truss) and 3153 (Yap): no authoritative ordinal emerged from the exact-ISBN search; retail claims are insufficient.

Do not re-query the same manifestation solely for an ordinal without a new source or discriminator.

Independent primary-publisher checks also confirm the explicit first-edition labels on Rauch, Matoušek, Armstrong, Rio and Athreya/Ney; distinct reprint or digital dates remain excluded. CiNii record BA0044917X identifies both English Geometry volumes as translations from French; BA90934536 explicitly identifies the 1977 French source. Meier's earlier ENP and later Chlef/Springer records support the French translation, not a particular French ordinal.
