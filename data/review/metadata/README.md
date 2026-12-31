# Metadata enrichment status

This is a new pass over the reviewed catalogue. Retain the original reviewed dump (2,310 records) as a reproducible baseline. Do not equate missing ISBN with an error: older books, articles, notes and reports may never have had one. A blank edition label does not prove a first edition. A source may intentionally omit details; only enrich the selected bibliographic edition when the evidence identifies it. Do not assign print ISBNs to digital records or reinterpret stock. Never modify raw source citations.

## Final checkpoint — 23 December 2026

The prioritized metadata pass is complete (45 evidence notes, migrations 214–262). All SQL previews, guarded applications and final global checks succeeded. The original dump remains step 213; the results below refer to the isolated test database after replaying the migrations, not to the downloadable archive or any existing user database.

| Indicator | Baseline | Final | Improvement |
|---|---:|---:|---:|
| Book records | 2310 | 2310 | 0 |
| Missing ISBN | 2177 | 1935 | 242 filled |
| Invalid ISBN format/checksum | 2 | 0 | 2 repaired |
| Missing year | 1743 | 1690 | 53 filled (net) |
| Unspecified edition | 2105 | 2033 | 72 filled (net) |
| Missing publisher | 1038 | 961 | 77 filled (net) |
| Blank displayed author | 100 | 42 | 58 filled |
| Explicitly partial author list | 33 | 7 | 26 completed |
| Unresolved author credits | 7 | 7 | 0 |
| Author authorities | 1089 | 1178 | 89 net additions |
| Contributor links | 3327 | 3739 | 412 net additions |

Final checkpoint diagnostic: 3082 raw source rows, 3211 citation links, 564 inventory declarations, 1236 declared copies (not a deduplicated physical count). The protected source and stock data were compared inside the guarded migrations; no merge or inventory reinterpretation was made. The final read-only diagnostic is `sql/diagnostics/audit_metadata_final_checkpoint.sql`.

The remaining 187 dated ISBN candidates include 33 likely physical and 58 edition-labelled (overlapping filters); prior decisions and the 45 evidence notes document the assessed holds. Many other blank fields represent undated generic references, digital formats, older publications, unsigned documents or records with insufficient evidence. This is a prioritized enrichment review, not proof that every missing field across all 2310 records is resolvable.

## Initial and current audit

| Metric | Baseline | After batch 001 | After batch 002 | After batch 003 | After batch 004 | After batch 005 | After batch 006 | After batch 007 | After batch 008 | After batch 009 | After batch 010 | After batch 011 | After batch 012 | After batch 013 | After batch 014 | After batch 015 | After batch 016 | After batch 017 | After batch 018 | After batch 019 | After batch 020 | After batch 021 | After batch 022 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Records | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 | 2310 |
| Blank ISBN | 2177 | 2172 | 2165 | 2165 | 2165 | 2155 | 2149 | 2146 | 2146 | 2146 | 2138 | 2131 | 2119 | 2115 | 2104 | 2097 | 2090 | 2090 | 2090 | 2086 | 2086 | 2086 | 2084 |
| Non-empty ISBN failing format/checksum | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Missing publication year | 1743 | 1743 | 1743 | 1740 | 1735 | 1730 | 1725 | 1717 | 1717 | 1717 | 1710 | 1704 | 1704 | 1704 | 1704 | 1704 | 1704 | 1704 | 1704 | 1700 | 1696 | 1695 | 1690 |
| Unspecified edition label | 2105 | 2105 | 2105 | 2104 | 2097 | 2092 | 2089 | 2088 | 2088 | 2088 | 2086 | 2083 | 2083 | 2083 | 2083 | 2083 | 2083 | 2083 | 2083 | 2083 | 2083 | 2082 | 2081 |
| Missing publisher | 1038 | 1038 | 1038 | 1033 | 1014 | 1007 | 989 | 986 | 986 | 986 | 982 | 978 | 978 | 978 | 978 | 978 | 978 | 978 | 978 | 977 | 972 | 971 | 966 |
| Blank displayed author | 100 | 100 | 100 | 90 | 71 | 64 | 45 | 42 | 42 | 42 | 42 | 42 | 42 | 42 | 42 | 42 | 42 | 42 | 42 | 42 | 42 | 42 | 42 |
| Partial author list | 33 | 33 | 33 | 33 | 33 | 33 | 33 | 27 | 24 | 22 | 22 | 22 | 22 | 22 | 22 | 22 | 22 | 16 | 11 | 10 | 10 | 9 | 9 |
| Unresolved author credits | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 |

Fields overlap, so the numbers cannot be added to count records. The baseline contains 110 records with a known year, publisher, author and edition label but missing ISBN, for prioritized review. The audit is repeatable with `sql/diagnostics/audit_reviewed_metadata.sql` (read-only; returns all evidence as JSON as well as counts).

## Applied batches

1. [ISBN validation and enrichment](001_isbn.md), migration `sql/data/214_metadata_isbn.sql`. Five additions and two corrections. Preview and global validation succeeded on the isolated restored archive.
2. [Seven edition-specific ISBN additions](002_isbn.md), migration `sql/data/215_metadata_isbn.sql`. The Ulmer 933/1026 conflict is held for review; no merge performed.
3. [Author credits, publishers and dates](003_credits_and_dates.md), migration `sql/data/216_metadata_credits.sql`. Ten author displays, five publishers, three years, one edition label.

4. [CY Cergy Paris Université guide](004_cyu_credits.md), migration `sql/data/217_metadata_cyu_credits.sql`. Nineteen author displays and publishers, five years, seven edition labels; printed and digital records remain distinct.

5. [New verified author identities and format-specific ISBNs](005_new_authorities_and_isbn.md), migration `sql/data/218_metadata_new_authorities.sql`. Three author identities, seven attribution and publisher completions, five dates and editions, ten ISBNs.

6. [Source references and CY credits](006_source_credits.md), migration `sql/data/219_metadata_source_credits.sql`. Nineteen attributions, 18 publishers, five years, three edition labels, six ISBNs.

7. [Complete partial credit lists and correct a mistaken name](007_full_author_lists.md), migration `sql/data/220_metadata_full_author_lists.sql`. Three blank and six partial author lists, one wrong first name corrected, three publishers, eight years, one edition and three ISBNs.

8. [Full H&K Annales author rosters](008_hk_rosters.md), migration `sql/data/221_metadata_hk_rosters.sql`. Three partial lists completed, 29 new identities, 44 links; no other field changed.

9. [Remaining H&K Annales author rosters](009_hk_rosters.md), migration `sql/data/222_metadata_hk_rosters.sql`. Two partial lists completed, five new identities, 27 links; no other field changed.

10. [Eight CY print edition identifications](010_cyu_print.md), migration `sql/data/223_metadata_cyu_print.sql`. Eight ISBNs, seven years, four publishers and two edition labels; authors and source/inventory data unchanged.

11. [Seven further CY print edition identifications](011_cyu_print.md), migration `sql/data/224_metadata_cyu_print.sql`. Seven ISBNs, six years, four publishers, three edition labels; two ISBN collisions documented without merges.

12. [Twelve dated print ISBNs](012_dated_isbn.md), migration `sql/data/225_metadata_dated_isbn.sql`. Twelve ISBNs added and one inaccurate publication year corrected; one ISBN collision and two binding ambiguities documented.

13. [Five format-specific digital ISBNs](013_digital_isbn.md), migration `sql/data/226_metadata_digital_isbn.sql`. Corrects the paper ISBN on 963, and adds four eISBNs; leaves all print records intact.

14. [Eleven dated print ISBNs with source-list checks](014_dated_print.md), migration `sql/data/227_metadata_dated_print.sql`. Guards against online jury references; Demazure digital and Biggs binding ambiguity held.

15. [Seven dated print ISBNs and corrected imprint](015_dated_print.md), migration `sql/data/228_metadata_dated_print.sql`. Gourdon collision and Allaire shared ISBN held.

16. [Seven more dated print ISBNs](016_dated_print.md), migration `sql/data/229_metadata_dated_print.sql`. Foata edition and Zygmund publisher clarified; Katznelson binding and Jacobson I date held.

17. [Six incomplete contributor rosters](017_partial_rosters.md), migration `sql/data/230_metadata_partial_rosters.sql`. 54 links and three new author identities; director and translator roles documented separately.

18. [Five additional contributor rosters](018_partial_rosters.md), migration `sql/data/231_metadata_partial_rosters.sql`. 36 links, 12 new identities; resolved Szpirglas OCR ambiguity using the separate jury row.

19. [Albert roster and four print records](019_albert_and_print.md), migrations `sql/data/232_metadata_albert_roster.sql` then `sql/data/233_metadata_print_identifiers.sql`. Five links, one identity, four ISBNs and years; Risler–Boyer mixed format held.

20. [Imprints and unflagged coauthor omissions](020_imprints_and_coauthors.md), migration `sql/data/234_metadata_imprints_and_coauthors.sql`. Five publishers, four years, three credit links and two new author identities; diagnostic for explicit raw fields found no omissions.

21. [Deschamps–Moulin dated original source](021_deschamps_roster.md), migration `sql/data/235_metadata_deschamps_roster.sql`. Six new links, five authorities, publisher/year/edition, and one partial roster completed. Barreira translator role documented without author change.

22. [Dates in titles and overlooked imprints](022_dated_titles.md), migration `sql/data/236_metadata_dated_titles.sql`. Five publishers, five years, two ISBNs, one edition and one credit; French raw-field audit and dated-title holds.

23. [Unflagged coauthor omissions](023_unflagged_coauthors.md), migration `sql/data/237_metadata_unflagged_coauthors.sql`. Five contributor links on four records, two new authorities; explicit collaborator roles documented.

24. [L3 rosters and author-name conflict verification](024_l3_rosters_and_author_conflicts.md), migration `sql/data/238_metadata_l3_rosters.sql`. Nineteen contributor links, two missing publishers and one series-as-publisher correction. Seven conflicting imported first names verified without authority changes.

25. [Cassini lecture credits](025_cassini_lecture_credits.md), migration `sql/data/239_metadata_cassini_lecture_credits.sql`. Correct volume-specific directors, identify the Rennes volume 1 and complete its chapter roster; ten net links, eight new authorities.

26. [Pearson L2 rosters and remaining partial-source holds](026_l2_rosters_and_partial_holds.md), migration `sql/data/240_metadata_l2_rosters.sql`. Forty contributor links on four records, three publishers, seven explicitly partial records held with reasons.

27. [Dated physical-source ISBN review](027_dated_physical_isbn.md), migration `sql/data/241_metadata_dated_physical_isbn.sql`. Nine ISBNs, two edition labels; initial targeted diagnostic identified 82 likely physical candidates.

28. [Physical print ISBNs and publisher correction](028_dated_physical_isbn.md), migration `sql/data/242_metadata_dated_physical_isbn.sql`. Eight ISBNs, one edition, one corrected publisher.

29. [Dated physical-source ISBNs and overlap holds](029_dated_physical_isbn.md), migration `sql/data/243_metadata_dated_physical_isbn.sql`. Seven ISBNs, edition overlaps documented; 2,060 blank ISBNs, zero invalid.

30. [Physical print identifiers and editorial dates](030_dated_physical_isbn.md), migration `sql/data/244_metadata_dated_physical_isbn.sql`. Thirteen ISBNs and two edition labels; 2,047 blank ISBNs, zero invalid.

31. [Last dated physical-source pass](031_dated_physical_isbn.md), migration `sql/data/245_metadata_dated_physical_isbn.sql`. Twelve ISBNs and one edition label; 33 remaining physical candidates are documented holds.
32. [Edition-specific identifiers outside the physical-source filter](032_edition_identifiers.md), migration `sql/data/246_metadata_edition_identifiers.sql`. Three ISBNs, including earlier editorially identified 1998 first edition of Kahane–Lemarié-Rieusset. 2,032 missing, zero invalid; retail-format and binding holds.
33. [Edition-specific identifiers and overlooked contributor links](033_edition_credits_and_identifiers.md), migrations `sql/data/247_metadata_edition_identifiers.sql` and `sql/data/248_metadata_edition_credits.sql`. Three ISBNs and eighteen author links on four other records, with remaining edition-specific holds documented.
34. [Historical dated print identifiers](034_historical_isbn.md), migration `sql/data/249_metadata_historical_isbn.sql`. Six ISBNs, one edition and one publisher correction; 2,023 blank ISBNs, zero invalid.
35. [Historical volume-specific identifiers](035_historical_isbn.md), migration `sql/data/250_metadata_historical_isbn.sql`. Twelve ISBNs and three edition labels; 2,011 blank ISBNs, zero invalid.
36. [Historical identifiers and volume-specific holds](036_historical_isbn.md), migration `sql/data/251_metadata_historical_isbn.sql`. Twelve ISBNs, four edition labels; 1,999 blank ISBNs, zero invalid.
37. [Historical volume credits and dates](037_historical_credit_corrections.md), migration `sql/data/252_metadata_historical_credit_corrections.sql`. Six ISBNs, three corrected publication years, one edition, two credit replacements and two additions. 1,993 blank ISBNs, zero invalid.
38. [Historical print identifiers and edition labels](038_historical_isbn.md), migration `sql/data/253_metadata_historical_isbn.sql`. Twelve ISBNs, seven edition labels; 1,981 blank ISBNs, zero invalid.
39. [Last historical dated review](039_historical_isbn.md), migration `sql/data/254_metadata_historical_isbn.sql`. Seven ISBNs and four edition labels; 1,974 blank ISBNs, zero invalid.
40. [Modern dated references](040_modern_isbn.md), migration `sql/data/255_metadata_modern_isbn.sql`. Two ISBNs; five holds documented. 1,972 blank ISBNs, zero invalid.
41. [Modern dated titles and editions](041_modern_isbn.md), migration `sql/data/256_metadata_modern_isbn.sql`. Eight ISBNs, five edition labels; nine holds. 1,964 blank ISBNs, zero invalid.
42. [Modern editions, identifiers and imprint correction](042_modern_isbn.md), migration `sql/data/257_metadata_modern_isbn.sql`. Six ISBNs, two edition labels and one publisher correction. 1,958 blank ISBNs, zero invalid.

43. [Modern dated titles and media holds](043_modern_isbn.md), migration `sql/data/258_metadata_modern_isbn.sql`. Seven ISBNs, one edition label and one publisher correction; 1,951 blank ISBNs, zero invalid.

44. [Modern dated titles and complete credits](044_modern_isbn_and_credits.md), migrations `sql/data/259_metadata_objectif_credits.sql` and `sql/data/260_metadata_modern_isbn.sql`. Twelve ISBNs, four edition labels, two author links; 1,939 blank ISBNs, zero invalid.

45. [Final dated-reference review](045_final_dated_review.md), migrations `sql/data/261_metadata_pearson_credits.sql` and `sql/data/262_metadata_final_dated_isbn.sql`. Four ISBNs, seven edition labels, seven contributor links.

Restore the baseline in a **new test database**. From the repository root, run `psql -X -v ON_ERROR_STOP=1 -d YOUR_TEST_DB -f sql/data/214_metadata_isbn_preview.sql` to preview without changes; then run the same command with `sql/data/214_metadata_isbn.sql` to apply the tested batch, followed by `sql/10_validate_database.sql`. After 214, preview and apply 215, then 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261 and 262, in that order, validating each. Never rerun an already applied batch; its preconditions fail intentionally.

## Further review — resumed 24 December 2026

46. [Undated imprints, first pass](046_undated_imprints.md), migration `sql/data/263_metadata_undated_imprints.sql`. Thirteen previously blank publishers filled, leaving 948 blank. Preview, guarded application, global validation and checkpoint diagnostic passed; no other field changed. Replay after step 262.

47. [Verified author identity and ISBN](047_verified_authority_and_isbn.md), migration `sql/data/264_metadata_verified_authority_and_isbn.sql`. One ISBN, one edition label and one corrected author link; 1,934 blank ISBNs, 2,032 unspecified editions and zero invalid ISBNs. Preview, application and global validation succeeded. Replay after 263.

48. [Undated imprints and complete book rosters](048_undated_imprints_and_rosters.md), migration `sql/data/265_metadata_undated_imprints_and_rosters.sql`. 22 publishers, one edition label and six existing-author links added. 926 blank publishers, 2,031 unspecified editions, 3,745 contributor links. All guarded checks succeeded; replay after 264.

49. [Dated imprints, exact source formats and missing credits](049_dated_imprints_and_rosters.md), migration `sql/data/266_metadata_dated_imprints_and_rosters.sql`. 20 publishers, nine ISBNs (two verified CYU digital), four edition labels, one date correction and 17 contributor links (three new authorities). 906 blank publishers, 1,925 blank ISBNs, 2,027 unspecified editions and 3,762 credits. All guarded checks succeeded; replay after 265.

50. [IREMS oral preparation and dated imprints](050_irems_oral_imprints.md), migration `sql/data/267_metadata_irems_oral_imprints.sql`. 24 publishers, four print ISBNs, two edition labels; 882 blank publishers, 1,921 blank ISBNs, 2,025 unspecified editions. Guarded preview, apply and checks passed; replay after 266.

51. [Classic imprints and confirmed identifiers](051_classic_imprints_and_identifiers.md), migration `sql/data/268_metadata_classic_imprints_and_identifiers.sql`. 13 publishers, one ISBN and one edition label; 869 blank publishers, 1,920 blank ISBNs, 2,024 unspecified editions. All guarded checks passed; replay after 267.

52. [French imprints and complete contributor rosters](052_french_imprints_and_rosters.md), migration `sql/data/269_metadata_french_imprints_and_rosters.sql`. 25 publishers and 12 contributor links; 844 blank publishers, 3,774 links. All guarded checks passed; replay after 268.

53. [Computer science imprints and contributor rosters](053_cs_imprints_and_rosters.md), migration `sql/data/270_metadata_cs_imprints_and_rosters.sql`. Ten publishers, one edition and nine contributor links (three new authorities); 834 blank publishers, 2,023 unspecified editions, 3,783 links. All guarded checks passed; replay after 269.

54. [Computer science original documents and imprints](054_cs_original_documents.md), migration `sql/data/271_metadata_cs_original_documents.sql`. 19 publishers, four added contributor links, one corrected link and title, one resolved contributor and volume/subtitle. Guarded preview retry, application and validation passed; 815 missing publishers, 6 unresolved author strings. Replay after 270.

55. [Mathematical imprints and dated original lesson evidence](055_math_imprints.md), migration `sql/data/272_metadata_math_imprints.sql`. 19 publishers filled; 796 blank publishers. All guarded checks passed; replay after 271.

56. [Mathematical imprints, identified article and coauthor](056_math_imprints_article_credit.md), migration `sql/data/273_metadata_math_imprints_article_credit.sql`. 26 publishers, one existing contributor link, one article title and year with DOI note; 770 missing publishers, 1,689 missing years. All guarded checks passed; replay after 272.

57. [Mathematical imprints and confirmed Salomaa](057_math_imprints_salomaa.md), migration `sql/data/274_metadata_math_imprints.sql`. 20 publishers filled; 750 blank publishers. All guarded checks passed; replay after 273.

58. [Mathematical imprints and dated second edition](058_math_imprints_bernis.md), migration `sql/data/275_metadata_math_imprints.sql`. 21 publishers, one edition and one year filled; 729 blank publishers, 1,688 missing years. All guarded checks passed; replay after 274.

59. [Mathematical imprints and identified editions](059_math_imprints_new_series.md), migration `sql/data/276_metadata_math_imprints.sql`. 21 publishers, seven dates, six edition labels; 708 blank publishers, 1,681 missing years, 2,016 unspecified editions. All guarded checks passed; replay after 275.

60. [OCR corrections and complete contributor rosters](060_ocr_and_rosters.md), migration `sql/data/277_metadata_ocr_and_rosters.sql`. 15 missing publishers, six corrected publishers, one title, one author authority correction, one new authority, 14 contributor links; 693 blank publishers, 3,802 credits. All guarded checks passed; replay after 276.

61. [Mathematical imprints and source-specific edition](061_math_imprints_and_edition.md), migration `sql/data/278_metadata_math_imprints_and_edition.sql`. 32 publishers, five years, one new edition and five normalized existing labels, one contributor link; 661 blank publishers, 1,676 missing years, 2,015 unspecified editions. Guarded preview retry, application and checks passed; replay after 277.

62. [Mathematical imprints and Ciarlet/Pearson contributor rosters](062_math_imprints_rosters.md), migration `sql/data/279_metadata_math_imprints_rosters.sql`. 34 publishers, five years, five clarified existing edition fields, seven contributor links and one new authority; 627 missing publishers, 1,671 missing years, 3,810 credits. All guarded checks passed; replay after 278.

63. [Further mathematical imprints](063_math_imprints.md), migration `sql/data/280_metadata_math_imprints.sql`. Eleven publishers, two years and one clarified existing edition label; 616 blank publishers, 1,669 missing years. All guarded checks passed; replay after 279.

64. [Mathematical imprints and Pham author role](064_math_imprints_pham.md), migration `sql/data/281_metadata_math_imprints.sql`. 23 publishers filled; 593 missing publishers. All guarded checks passed; replay after 280.

65. [Mathematical imprints and explicit editions](065_math_imprints_editions.md), migration `sql/data/282_metadata_math_imprints.sql`. 17 publishers, six years and six edition labels; 576 missing publishers, 1,663 missing years, 2,009 unspecified editions. All guarded checks passed; replay after 281.

66. [Mathematical imprints and licence/chaos contributors](066_licence_chaos_imprints.md), migration `sql/data/283_metadata_imprints_licence_chaos.sql`. 18 publishers, one year and four contributor links (two new authorities); 558 missing publishers, 41 records without author and eight partial lists. All guarded checks passed; replay after 282.

67. [Computer science publisher and contributor metadata](067_cs_rosters.md), migration `sql/data/284_metadata_cs_rosters.sql`. Nine publishers, two years, 21 contributor links and four new authorities; 549 blank publishers, 3,835 credits. All guarded checks passed; replay after 283.

68. [Computer science imprints, editions and contributors](068_cs_imprints_editions.md), migration `sql/data/285_metadata_cs_imprints_editions.sql`. 22 publishers, three dates, two clarified edition labels, five contributor links and two new authorities, one title correction; 527 blank publishers and 3,840 credits. All guarded checks passed; replay after 284.

69. [Further mathematical imprints and contributor credits](069_math_imprints_credits.md), migration `sql/data/286_metadata_math_imprints_credits.sql`. Twelve publishers, one date, one ISBN, three contributor links and two new author authorities; 515 blank publishers and 3,843 credits. Guarded rollback preview, application and validation passed; replay after 285.

70. [Exact linked course, article and book evidence](070_linked_documents.md), migration `sql/data/287_metadata_linked_documents.sql`. 30 document notices enriched, 29 exact title changes, 18 years, ten version labels, one imprint, three credits; 514 blank publishers, 40 notices without author, 3,846 credits. Guarded rollback preview, application and validation passed; replay after 286.

71. [Remaining original linked documents](071_remaining_linked_documents.md), migration `sql/data/288_metadata_remaining_linked_documents.sql`. 40 notices enriched, 35 title changes, 24 dates, 11 version labels, three author credits; 37 notices without author, 3,849 contributor links. Guarded rollback preview, application and validation passed; replay after 287.

72. [Original bibliographic keys and online books](072_original_reference_keys.md), migration `sql/data/289_metadata_original_reference_keys.sql`. 25 notices, 16 publishers filled, 19 cited years, six version/edition labels, 20 normalized titles, two existing-author links; 498 blank publishers, 1,595 missing years, 3,851 contributor links. Guarded rollback preview, application and validation passed; replay after 288.

73. [Laura Gay bibliography imprints and abbreviated volumes](073_laura_gay_bibliography.md), migration `sql/data/290_metadata_laura_gay_bibliography.sql`. 28 notices, 26 publishers, six corrected titles, one year, one clarified edition label, five existing-author links; 472 blank publishers, 1,594 missing years, 3,856 contributor links. Guarded rollback preview, application and validation passed; replay after 289.

74. [Probability, analysis and Monier imprints](074_probability_and_monier.md), migration `sql/data/291_metadata_probability_and_monier.sql`. 28 notices, 24 publishers filled, two imprint corrections, two online labels, one year and one existing-author link; 448 blank publishers, 1,593 missing years, 3,857 contributor links. Guarded rollback preview, application and validation passed; replay after 290.

75. [Remaining print imprints](075_remaining_print_imprints.md), migration `sql/data/292_metadata_remaining_print_imprints.sql`. Twelve publishers filled, revised edition clarified and its original year supplied; 436 missing publishers and 1,592 missing years. Guarded rollback preview, application and validation passed; replay after 291.

76. [Scribd bibliography imprints](076_scribd_print_imprints.md), migration `sql/data/293_metadata_scribd_print_imprints.sql`. 25 publishers filled, four original dates of expressly cited editions or fascicles; 411 missing publishers and 1,588 missing years. Guarded rollback preview, application and validation passed; replay after 292.

77. [Lamboley online course versions](077_lamboley_course_versions.md), migration `sql/data/294_metadata_lamboley_courses.sql`. Nine notices, five missing years supplied, eight clarified existing online labels; 1,583 missing years, 411 missing publishers. Guarded rollback preview, application and validation passed; replay after 293.

78. [Original years of identified editions](078_explicit_edition_years.md), migration `sql/data/295_metadata_explicit_edition_years.sql`. Fifteen original edition years filled and eight existing labels clarified; 1,568 missing years. Guarded rollback preview, application and validation passed; replay after 294.

79. [Historical jury identifiers](079_historical_jury_identifiers.md), migration `sql/data/296_metadata_historical_jury_identifiers.sql`. Four print ISBNs and one original year; 1,915 missing ISBNs, 1,567 missing years. Guarded rollback preview, application and validation passed; replay after 295.

80. [Historical jury print works](080_historical_jury_print_works.md), migration `sql/data/297_metadata_historical_jury_print_works.sql`. Six print ISBNs and six original years; 1,909 missing ISBNs, 1,561 missing years. Guarded rollback preview, application and validation passed; replay after 296.

81. [Remaining historical jury identifiers and original dates](081_historical_jury_remaining_identifiers.md), migration `sql/data/298_metadata_historical_jury_remaining_identifiers.sql`. Two ISBNs and two years; 1,907 missing ISBNs, 1,559 missing years. Guarded rollback preview, application and validation passed; replay after 297.

82. [Original years corroborated by the historical jury candidates](082_historical_jury_original_years.md), migration `sql/data/299_metadata_historical_jury_original_years.sql`. Ten original publication years, no ISBN assigned; 1,549 missing years. Guarded rollback preview, application and validation passed; replay after 298.

83. [Named historical jury volumes and original years](083_historical_jury_named_volumes.md), migration `sql/data/300_metadata_historical_jury_named_volumes.sql`. Ten original publication years, no ISBN assigned; 1,539 missing years. Guarded rollback preview, application and validation passed; replay after 299.

84. [Historical jury original series and dates](084_historical_jury_original_series.md), migration `sql/data/301_metadata_historical_jury_original_series.sql`. 22 original publication years, no ISBN assigned; 1,517 missing years. Guarded rollback preview, application and validation passed; replay after 300.

85. [Historical jury French works and translation](085_historical_jury_french_works.md), migration `sql/data/302_metadata_historical_jury_french_works.sql`. 18 original publication years and one publisher; 1,499 missing years and 410 publishers. Guarded rollback preview, application and validation passed; replay after 301.

86. [Historical jury edition dates](086_historical_jury_edition_dates.md), migration `sql/data/303_metadata_historical_jury_edition_dates.sql`. 14 original publication years and one edition label; 1,485 missing years and 1,979 unspecified edition labels. Guarded rollback preview, application and validation passed; replay after 302.

87. [Historical jury identified imprints](087_historical_jury_imprints.md), migration `sql/data/304_metadata_historical_jury_imprints.sql`. Nine original publication years and two edition labels; 1,476 missing years and 1,977 unspecified edition labels. Guarded rollback preview, application and validation passed; replay after 303.

88. [Identified editions and journal articles](088_identified_books_articles.md), migration `sql/data/305_metadata_identified_books_articles.sql`. Six original years, two publishers, one edition label, one completed title and two journal notes; 1,470 missing years, 408 missing publishers. Guarded rollback preview, application, global validation and both audits passed; replay after 304.

89. [Periodicals and identified book credits](089_periodicals_and_credits.md), migration `sql/data/306_metadata_periodicals_and_credits.sql`. Four original years, three publishers, one ISBN, one author link and three normalized titles; 405 publishers, 1,466 years, 1,906 ISBNs missing. Guarded rollback preview, apply, global validation and both audits succeeded; replay after 305.

90. [Numbered jury volumes and identifiers](090_numbered_jury_volumes.md), migration `sql/data/307_metadata_numbered_jury_volumes.sql`. Fifteen print ISBNs and eleven original years; 1,891 missing ISBNs, 1,455 missing years. Guarded rollback preview, application, global validation and both audits passed; replay after 306.

91. [Jury series and credits](091_jury_series_and_credits.md), migration `sql/data/308_metadata_jury_series_and_credits.sql`. Twelve print ISBNs, twelve original years and one author link; 1,879 ISBNs, 1,443 years missing. Guarded rollback preview, apply, global validation and both audits passed; replay after 307.

92. [Exact print volumes and probability books](092_jury_analysis_probability.md), migration `sql/data/309_metadata_jury_analysis_probability.sql`. Eight ISBNs, eight original years; 1,871 ISBNs and 1,435 years missing. Guarded rollback preview, apply, global validation and both audits passed; replay after 308.

93. [Identified print editions and separated volumes](093_jury_print_probability_geometry.md), migration `sql/data/310_metadata_jury_print_probability_geometry.sql`. Twelve ISBNs, ten years; 1,859 ISBNs and 1,425 years missing. Guarded rollback preview, apply, global validation and both audits passed; replay after 309.

94. [Classic series and verified print identifiers](094_jury_classic_series.md), migration `sql/data/311_metadata_jury_classic_series.sql`. Nine ISBNs, seven years; 1,850 ISBNs and 1,418 years missing. Duplicate guard rejected first preview; revised rollback preview, apply, global validation and both audits passed; replay after 310.

95. [Gostiaux volumes and verified print identifiers](095_jury_gostiaux_and_print.md), migration `sql/data/312_metadata_jury_gostiaux_and_print.sql`. Nine ISBNs, nine original years; 1,841 ISBNs and 1,409 years missing. Duplicate guard rejected first preview; diagnostic, revised rollback preview, apply, global validation and both audits passed; replay after 311.

96. [Henrici, Lehning and independently verified print volumes](096_jury_henrici_lehning.md), migration `sql/data/313_metadata_jury_henrici_lehning.sql`. Ten ISBNs, twelve years; 1,831 ISBNs and 1,397 years missing. Duplicate guard rejected first preview; diagnostic, revised rollback preview, apply, global validation and both audits passed; replay after 312.

97. [Verified probability, analysis and algebra print works](097_jury_probability_algebra.md), migration `sql/data/314_metadata_jury_probability_algebra.sql`. Thirteen ISBNs, thirteen years; 1,818 ISBNs and 1,384 years missing. Guarded rollback preview, apply, global validation and both audits passed; replay after 313.

98. [Distinct Monier and Pólya–Szegő volumes](098_jury_monier_polya.md), migration `sql/data/315_metadata_jury_monier_polya.sql`. Thirteen ISBNs, thirteen years, two title corrections and two contributor links; 1,805 ISBNs and 1,371 years missing. Duplicate guard rejected first preview; diagnostic, revised rollback preview, apply, global validation and both audits passed; replay after 314.

99. [Verified Ramis to Schwartz print records](099_jury_ramis_to_schwartz.md), migration `sql/data/316_metadata_jury_ramis_to_schwartz.sql`. Twelve ISBNs, six years, one publisher OCR correction; 1,793 ISBNs and 1,365 years missing. Guarded rollback preview, apply, global validation and both audits passed; replay after 315.

100. [Verified Serfati to Zavidovique print records](100_jury_serfati_zavidovique.md), migration `sql/data/317_metadata_jury_serfati_zavidovique.sql`. Fifteen ISBNs, twelve years, one incomplete publisher completed; 1,778 ISBNs and 1,353 years missing. Duplicate guard rejected first preview; diagnostic, revised rollback preview, apply, global validation and both audits passed; replay after 316.

101. [Remaining physical jury entries and Princeton coauthors](101_remaining_jury_print.md), migration `sql/data/318_metadata_remaining_jury_print.sql`. Sixteen ISBNs, thirteen years, one publisher correction, four contributor links; 1,762 ISBNs and 1,340 years missing. Duplicate and ISBN guards rejected first two previews; diagnostic, revised rollback preview, apply, global validation and both audits passed; replay after 317.

102. [Verified specific jury roster corrections](102_jury_roster_corrections.md), migration `sql/data/319_metadata_jury_roster_corrections.sql`. Three ISBNs, three years, one edition, two normalized titles and one contributor replacement (one removed, one added); 1,759 ISBNs and 1,337 years missing. Guarded rollback preview, apply, global validation and both audits passed; replay after 318.

103. [Final targeted physical-source review and remaining evidence gaps](103_final_print_candidates.md), migration `sql/data/320_metadata_final_print_candidates.sql`. Five print ISBNs, five years and one publisher correction; 1,754 ISBNs and 1,332 years missing. Guarded rollback preview, apply, global validation and both audits passed; replay after 319. Final review cycle complete; further work requires new evidence rather than speculative assignments.

The new pass targets missing fields on previously unreviewed undated references and new source-specific evidence, not speculative edition assignment. Before choosing any future ISBN, check `data/review/duplicate_edition_holds.md`, per-title notes and original source identities; preserve distinct media, editions and raw citations. Do not infer a missing field or invent a unique stock total. The original 2,310-record archive remains unchanged until a new full export is separately authorized, restored and verified.
