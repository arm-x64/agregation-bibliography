# Second duplicate review and four completed merges

**The reconstructed PostgreSQL catalog now has 2,509 books.** The second pass merged four pairs and left the other 123 shortlisted pairs untouched. Both passes together consolidated 692 duplicate records from the original 3,201 books.

| Retained ID | Removed ID | Edition retained | Source links after merge |
|---:|---:|---|---:|
| 540 | 2601 | Briane and Pagès, 3rd | 2 |
| 782 | 2793 | Lion, 2nd | 2 |
| 1014 | 1350 | Hauchecorne, 2nd, 2007 | 10 |
| 1105 | 1004 | Demailly, 4th, 2016 | 11 |

The [transaction](../../../sql/data/04_merge_reviewed_pairs.sql) moved five links, preserved all 3,204 source links and 576 holdings, and retained earlier merge notes. The two ISBN pairs now use ISBN-13 with the ISBN-10 in the notes. Book 1014 retains both subject descriptions. The two editions specified in titles now also appear in the edition field.

See the [eight original records](../../../tmp/second_pass/before_merge.csv), [four survivors](../../../tmp/second_pass/after_merge.csv), [transaction output](../../../tmp/second_pass/merge_applied.txt) and [validation results](../../../tmp/second_pass/validation_after_merge.txt). The SQL defaults to rollback and checks the pre-merge snapshot before writing. These IDs belong to the reconstructed database.

### Backup verification

The [restore comparison](../../../tmp/second_pass/verify_restore.txt) matched all eight public tables in the final dump to the merged database. Against the pre-merge backup, the [comparison script](../../../scripts/python/verify_second_pass.py) confirmed that only the four pairs and five reassigned links changed. All 246 records in the remaining 123 pairs were unchanged. The [restored catalog checks](../../../tmp/second_pass/validation_restored.txt) still show five incomplete source rows awaiting review.

The custom-format PostgreSQL backups are distributed separately. Their [SHA-256 checksums](../../../tmp/second_pass/backups.sha256) identify the 2,513-book backup and the 2,509-book export. Restore the latter into an empty database to use the completed catalog.

## Review of the 127 shortlisted pairs

The [decision register](decisions.csv) covers all 254 records in [likely.csv](likely.csv). These files preserve the original review of the 2,513-book snapshot. All four `RECOMMEND` decisions have been applied.

| Decision | Pairs | Evidence or next check |
|---|---:|---|
| Recommend | 4 | Two pairs have equivalent ISBNs and two specify the same edition in both titles. |
| Check year | 1 | Compare Cartan’s title pages with the separate course listing. |
| Check holdings | 2 | Reconcile overlapping volume 2 listings with the physical inventory. |
| Hold | 120 | The lists identify the work but leave the edition uncertain. |

### Equivalent ISBNs

| Book IDs | Title | Edition | Year | ISBN-10 | ISBN-13 |
|---|---|---|---|---|---|
| 1004 and 1105 | Analyse numérique et équations différentielles | 4th | 2016 | 2759819264 | 9782759819263 |
| 1014 and 1350 | Les contre-exemples en mathématiques | 2nd | 2007 | 2729834184 | 9782729834180 |

- **1004 and 1105** have 11 source links. Keep the ISBN-13 on 1105 and preserve the ISBN-10 in source history. The [Eyrolles listing](https://www.eyrolles.com/Sciences/Livre/analyse-numerique-et-equations-differentielles-9782759819263/) corroborates Demailly’s 2016 fourth edition.
- **1014 and 1350** have 10 source links. Keep the ISBN-13 and the descriptive edition label. One source says “D. Hauchecorne”. The [publisher](https://www.editions-ellipses.fr/fr/accueil/5328-les-contre-exemples-en-mathematiques-9782729834180.html) and [Biskra library](https://documentation.univ-biskra.dz/bibsenv/opac_css/index.php?id=4052&lvl=notice_display) support Bertrand Hauchecorne, 2007, second edition.

### Edition numbers in the titles

In the other 125 pairs, the structured year, edition and ISBN columns are empty on both sides. The [2026 jury report](../../../data/original/pdf/agreg.org__data__uploads__rapports__rapport_2026.pdf) and the [Rennes archive](../../../data/original/html/) explicitly agree on two editions. The archive identifies the bibliography as the **2007** jury list. Its 2010 capture date and the jury session dates give no publication year.

| Book IDs | Title | Edition | Jury PDF | Archived Rennes HTML | Jury copies to retain |
|---|---|---|---|---|---:|
| 540 and 2601 | Théorie de l’intégration, cours et exercices | 3rd | p. 159 | A, line 2616 | 3 on 540 |
| 782 and 2793 | Algèbre pour la licence, cours et exercices | 2nd | p. 175 | H, line 1147 | 1 on 782 |

### Why the other 123 pairs stay separate

- **556 and 2611** both say *Calcul différentiel (1971)*. Page 160 also lists *Cours de calcul différentiel (1971)* as 555. The archived course entry instead says 1977. Verify the title pages before assigning an edition. Preserve the separate counts of one and five.
- **509 and 2584** list Berger’s *Géométrie tome 2*. Page 157 also lists the subtitled second volume under Cédic/Nathan (505). Both 505 and 509 have one copy at the same location.
- **548 and 2235** list volume 2 of Caldero and Germoni. Page 160 lists three copies twice, once in the series (547) and once separately (548). [Riche’s bibliography](../../../data/original/pdf/riche.perso.math.cnrs.fr__livres.pdf) describes the two-volume set on page 1. Its extracted volume 2 row cannot clarify whether the three copies were counted twice.
- **120 other pairs** share title, author tokens and publisher across the 2007 and 2026 lists. Without an edition number, dated imprint or ISBN, these describe likely matches at work level. For 15 of them, `other_edition_leads` identifies records with the same normalized title and author tokens and additional publication details. Verify those details against the physical copies before adopting them.

### Source verification

The [source check](../../../scripts/python/check_likely_sources.py) reproduced the shortlist against the restored PostgreSQL database and matched all 275 links to 25 CSV files. The [evidence table](../../../tmp/second_pass/linked_evidence.csv) lists the original fields. Copy counts repeat for each source link to a book. Count each holding once, as in the [inventory checks](../../../tmp/second_pass/volume_checks.csv).

Five source locations required manual inspection. Page 163 and Rennes D, line 210 list the textbook and exercises jointly. IDs 1038 and 2640 describe the textbook, while 1039 and 2641 describe the exercises. For 2626, Rennes A, line 3800 spells Königsberg “K¨onisberg”. The [decision script](../../../scripts/python/document_pair_review.py) records those locations and verifies coverage. The [execution log](../../../logs/execution_log.md) contains the commands and results.

## Initial scan

[Source rows](likely_sources.csv) trace all 254 records to 275 source links. Filter on the two IDs. Each row gives the book ID, original filename and one-based data row after the header. Check the repaired CSV when one exists.

## Reading the results

| Comparison source | [Likely](likely.csv) | [Needs review](review.csv) | [Conflicting details](conflicts.csv) |
|---|---:|---:|---:|
| Original finder proposals | 91 | 173 | 1 |
| Original missing-author pairs | 0 | 43 | 0 |
| Other comparisons inside a proposed group | 15 | 16 | 0 |
| Additional comparisons | 21 | 241 | 477 |
| **Total pairs** | **127** | **473** | **478** |

Each unordered pair appears once. A book can appear in several comparisons, including in different reports. These counts cannot be added to estimate how many books to remove. The smaller ID appears first and carries no preference.

- [Review](review.csv) includes incomplete author lists, title variants and records that could fit multiple editions. For instance, book 517 lacks a year and could match either 2410 (1998) or 1603 (2004). Of the 473 comparisons, 137 flag competing editions.
- [Conflicts](conflicts.csv) lists reasons to keep entries separate pending further evidence. Some differences may only be spelling variants of a publisher. IDs 2720 and 3028 distinguish M′ and M. IDs 1023 and 1104 share an ISBN after conversion but differ in year and edition wording.

## How the scan worked

The [initial finder](../../../scripts/python/find_duplicate_books.py) proposed 265 links across 234 groups and reported 43 missing-author comparisons. Its [raw outputs](../../../tmp/second_pass/) are preserved for auditing. They contain ambiguous cases and should not be applied as a batch.

The [second check](../../../scripts/python/review_remaining_duplicates.py) validated the initial records against the restore, then compared additional pairs using the following evidence.

- Normalized titles ignore case, accents and punctuation. Exact titles need overlapping author evidence or incomplete names. Near titles need compatible surnames, at least 15 normalized characters per title, the same digit sequences and a SequenceMatcher ratio of at least 0.94. This can miss abbreviations and other substantial title changes.
- ISBNs are checked independently of title. Of 54 books with a valid ISBN, five pairs matched after converting ISBN-10 to ISBN-13. Two appear in each of the likely and review reports, and one appears in conflicts.
- The check compares volume, year, edition, publisher, ISBN, subtitle and language. It recognizes simple edition variants such as “2” and “2e édition” while retaining revision notes. It also checks for distinct subjects, tracks and Roman numerals.
- A likely pair requires matching normalized title and author tokens, supporting publisher or edition evidence, no conflicting or one-sided edition details, no competing editions, and no shared location or dependency. Two unknown dates still leave uncertainty.

The [execution log](../../../logs/execution_log.md) records the exact commands, database target, tests and outputs. The seven [offline tests](../../../scripts/python/test_review_remaining_duplicates.py) cover ISBN equivalence, title and author variants, editions, volumes and ambiguous records.
