# Batch 016 — dated print ISBNs

Seven blank ISBNs filled and two associated metadata corrections. The source-list diagnostic established that these references are dated bibliography records, without explicit online jury or CY ebook provenance, and found no existing equivalent ISBN.

| ID | ISBN (previously blank) | Evidence and decision |
|---:|---|---|
| 3017 | 9782100574247 | [Author's publication list](https://irma.math.unistra.fr/~foata/books.html) explicitly identifies 2012 three-author third edition; [university catalogue](https://documentation-beauvais.unilasalle.fr/index.php?id=17015&lvl=notice_display) confirms print ISBN. Edition label now 3e édition (collection Sciences sup), preserving collection information. |
| 3039 | 9782100064045 | [University library](https://pmb.univ-batna2.dz/opac_css/index.php?dcote=&id=24&lcote=3&location=7&lvl=section_see&main=&nb_per_page_custom=200&nbr_lignes=1479&nc=&page=1&plettreaut=&ssub=0), paper second edition Dunod 2002. |
| 3067 | 9780521890533 | [Cambridge publisher](https://www.cambridge.org/core/books/trigonometric-series/14770B6E25C9C2A3447D8F56C622201F), paperback 2003, third edition, both volumes. Publisher corrected from series Cambridge Mathematical Library to Cambridge University Press; original citation retained. |
| 3094 | 9780716719335 | [Contemporary Mathematical Gazette review](https://www.cambridge.org/core/journals/mathematical-gazette/issue/E8767A80BE11106321D178790F091F61?pageNum=3) confirms Freeman 1989 second edition II ISBN 0716719339; [description of physical hardcover](https://www.abebooks.fr/Basic-Algebra-II-Jacobson-Nathan-Freeman/32500571315/bd) corroborates. |
| 3097 | 9780387973296 | [Springer](https://link.springer.com/book/10.1007/978-1-4757-2103-4), original 1990 hardback, second edition; later softcover and ebook have other identifiers. |
| 3102 | 9780387942858 | [Springer](https://link.springer.com/book/10.1007/978-1-4612-4176-8), fourth edition copyright 1995, original hardback released late 1994; later softcover and ebook distinct. |
| 3108 | 9783540434986 | [Springer](https://link.springer.com/book/10.1007/978-3-642-56127-6), English Geometry 2002 paperback, separate from French original and later ebook. |

Holds: 3034 Katznelson third edition has both print bindings in 2004 ([Cambridge](https://www.cambridge.org/core/books/an-introduction-to-harmonic-analysis/67C4CE356E7420BA17F3F1337291EF82)); no binding evidence. 3093 Jacobson vol. I source says 1989 but second edition was published in 1985 ([university catalogue](https://ailisx.lib.unair.ac.id/opac/detail-opac?id=ea10e810f96fca6858e37fda9832ace147eed87c)); leave date and ISBN untouched until a 1989 printing or source error is established. 3051 Ramis remains held: [Publimath](https://publimath.fr/m1u99009/) identifies a Dunod second edition with another ISBN, not the cited Masson third edition.

Preview rollback and guarded apply, global validation and metadata audit all passed on isolated PostgreSQL 17.12. Records 2310, raw rows 3082, citation links 3211, stock rows 564, author authorities 1144 and credit links 3531 unchanged. Guard compares full protected-table fingerprints and all non-target catalogue fields. Missing ISBN 2097 → 2090; zero invalid ISBN. Original dump unchanged.
