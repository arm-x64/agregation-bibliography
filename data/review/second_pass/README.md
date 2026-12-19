# Remaining duplicate candidates

The read-only scan covered 2,513 books in the PostgreSQL 16 restore after the first 688 merges. The reports use IDs from that restore. No books were changed.

Start with [likely.csv](likely.csv). Its 127 pairs involve 254 distinct records. The two pairs at the top have matching ISBN-10 and ISBN-13 identifiers, titles, author names, publishers, publication years and editions.

| Book IDs | Title | Edition | Year | ISBN-10 | ISBN-13 |
|---|---|---|---|---|---|
| 1004 and 1105 | Analyse numérique et équations différentielles | 4th | 2016 | 2759819264 | 9782759819263 |
| 1014 and 1350 | Les contre-exemples en mathématiques | 2nd | 2007 | 2729834184 | 9782729834180 |

The other **125 pairs** match on normalized title, author tokens and publisher. Both sides lack year, edition label and ISBN. All 125 include a record from the 2026 jury report. In 124 pairs the archived Rennes bibliography also appears. The dates of the lists do not establish publication years. Confirm the edition before treating a pair as one book.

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
