# Linked author review

Apply sql/data/08_people.sql once from the repository root with psql on the migration 006 snapshot. It uses baseline.tsv and requires unchanged titles and original credits. Review the ID pairs in the SQL for matching catalog records.

The surname/initial audit folds punctuation and accents and checks long prefixes. Baker, Perrin and Thomas have distinct first names and works. Roberts/Robertson and Franchi/Franchini are prefix collisions. Four other pairs are variant spellings. The Frido author's [own site](https://laurent.claessens-donadello.eu/) uses Laurent Claessens. The merged names remain in author notes. This check can miss unrelated spellings or different initials.

## Evidence and limits

- [Springer](https://link.springer.com/book/10.1007/978-1-4757-1836-2) confirms Jean-Pic Berry in 2585. [Springer](https://link.springer.com/book/10.1007/978-0-387-69213-5) confirms Christiane Rousseau and Yvan Saint-Aubin for 888 despite the first initial.
- [Cambridge bibliography](https://www.cambridge.org/core/books/abs/riemann-surfaces-and-algebraic-curves/bibliography/1527F83D124152C8B146CBDA3A0FC986) expands M. A. Armstrong in 1432.
- [Routledge](https://www.routledge.com/link/link/p/book/9781584883241) supports David Collett despite the conflicting P. in 586 and 2628. For 3167 the [library record](https://belinrae.inrae.fr/index.php?id=204864&lvl=notice_display) and book 2038 support Brigitte Lucquin. For 3178 the two Oxford credits 707 and 2723 support Dominic Welsh.
- 256, 403, 2533 and 2614 retain incomplete-list flags. 1043 and 3037 follow the title and listed authors. Their conflicting import links still warrant review and have not been changed.
