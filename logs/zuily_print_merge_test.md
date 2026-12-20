# Zuily–Queffélec print duplicate: PostgreSQL 17 rehearsal

Base commit: `f4618e0`. Input: verified corrected PostgreSQL 17 archive with 2,496 books.

- Ran `bash scripts/bash/review_zuily_print_merge.sh "$PG17_BIN" "$REPLAY_CLUSTER" "$ARCHIVE" inspect` on a fresh isolated database. SUCCESS. Print records 1027 (2100811800) and 1089 (9782100811809) had the same ordered authors, fifth edition and 2020 date. Source links: one and ten, no overlap. Record 1089 held five exam-centre copies, record 1027 none. Neither had dependencies.
- [Dunod](https://www.dunod.com/prepas-concours/analyse-pour-agregation-agregationmaster-mathematiques) identifies 9782100811809 as the print ISBN and 9782100817085 separately as the ebook ISBN. Only the exact print pair is in scope.
- Ran `bash scripts/bash/review_zuily_print_merge.sh "$PG17_BIN" "$REPLAY_CLUSTER" "$ARCHIVE" verify`. SUCCESS. The preview rolled back, then the apply moved the single additional source to 1089, archived the retired print record and its original credit/source metadata, and left holdings and dependencies unchanged. The post-merge check and full catalog validation passed.
- Final: record 1089 holds 11 source links and five copies, retaining print ISBN 9782100811809. No ebook was touched. The test catalog contains 2,495 books, 3,082 original source rows, 3,211 source links, and 564 holdings records.
