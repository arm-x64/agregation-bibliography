2027-01-02 09:52:26 UTC: python3 -B scripts/review/inspect_413_catalogue_structure.py exit 0 (reproduced saved read-only inspection; initial equivalent inline inspection not pre-saved, corrected).
2027-01-02 09:52:26 UTC: python3 -B scripts/review/screen_413_isbn_editions.py exit 0 (reproduced saved read-only inspection; initial equivalent inline inspection not pre-saved, corrected).
2027-01-02 09:52:26 UTC: python3 -B scripts/review/screen_413_isbn_publishers.py exit 0 (reproduced saved read-only inspection; initial equivalent inline inspection not pre-saved, corrected).
2027-01-02 09:52:26 UTC: python3 -B scripts/review/screen_413_isbn_dates.py exit 0 (reproduced saved read-only inspection; initial equivalent inline inspection not pre-saved, corrected).
2027-01-02 09:52:26 UTC: python3 -B scripts/review/inspect_413_translation_books.py exit 0 (reproduced saved read-only inspection; initial equivalent inline inspection not pre-saved, corrected).
- 09:52 UTC: `python3 -B scripts/review/check_413_known_isbn.py > logs/metadata/413_known_isbn_sources.txt` success, all ten national title/ISBN records resolved; no explicit new ordinal, no changes. 2032 separate electronic/print date and same ISBN 2004 reprint, 2817 same ISBN reprint 2007; not assigned. Other catalogue copyright dates already recorded, not silently changed. 420 ISBN-known edition A_REVOIR; zero ISBN-known year A_REVOIR.
- 09:53 UTC: `python3 -B scripts/review/inspect_413_sources.py 563 452 640 209 932 2032 2569 2588 2817 3153 565 1250 673 674 2701 2702 1226 1367 1308` exit0; direct source citations recorded in 413_root_sources.txt.
- Independent source verification: publisher https://www.gabay-editeur.com/GANTMACHER-Theorie-des-matrices-t-I-et-II-1966 explicitly identifies Sarthou translation, Dunod 1966 and distinct 1990 combined reprint; https://bibliotheque.uasz.sn/index.php?id=19464&lvl=notice_display verifies Kolmogorov/Fomine Mir 1974 Russian translation; https://www.epflpress.org/produit/338/9782889150915/initiation-aux-probabilites confirms later American-edition translation (no ordinal selected for generic 1367). https://catalogue.bnf.fr/ark:/12148/cb42037240v confirms full Pearson 2009 title of 1777; university https://catalogue.univ-mosta.dz/fst/index.php?id=414&lvl=serie_see explicitly states first edition. Existing ISBN assigned 1097 retained; no copy to 1777. Original BnF edition has 837 pages while copied catalogue retail note says 992; no page count change.

- 2027-01-02 09:52:41 UTC: correction of previous timestamp: inspect_413_sources.py was run at 09:52 UTC (not 09:53).

- 2027-01-02 09:52:48 UTC: python3 -B scripts/review/check_date_edition_413_queue_root.py ../catalogue412-root.json exit 0.

- 2027-01-02 09:52:51 UTC: python3 -B scripts/review/update_413_documentation.py exit 0.

- 2027-01-02 09:53:18 UTC: independent agent PG17.12 exit0, six expected rejection tests, artifacts preserved. See [agent execution](413_metadata_execution.md) and [test](413_metadata_test.txt).
- 2027-01-02 09:53:18 UTC — `bash scripts/bash/restore_413_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test413-root` started, base f233d17926138866fa768d3055a51de889f68c67.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 412, all 23 baseline fingerprints matched. SHA-256: 8a3305115ea9087a78e8e9b827df6290f167e62c94f7ad380d542483c2b4d9ad  agregation-enriched-2320-413.dump.
- 2027-01-02 09:53:40 UTC — publication validation exit 0. Reports retained in isolated scratch.
