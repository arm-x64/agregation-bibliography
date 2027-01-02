# ISBN completion — final review 385 (catalogue remains 384)

**Result:** after the user's recurring completion request, the initial queue of 1,717 missing identifiers has been entirely adjudicated: **192 ISBNs added**, 1,525 evidence-based holds, **zero active unresolved queue entries**. The production catalogue on both public hostnames and staging remains checkpoint 384, independently verified on 2 January 2027. Do not confuse a blank ISBN with an ISBN that has been proved nonexistent: the remaining 1,525 records may benefit from new evidence about the exact edition, printing or medium. No new ISBN was admissible in either of the two independent broad closing passes.

| | Checkpoint 341 | Checkpoint 384 |
|---|---:|---:|
| Books | 2,320 | 2,320 |
| ISBN present | 603 (25.99%) | 795 (34.27%) |
| ISBN absent | 1,717 | 1,525 |
| Newly verified ISBN | — | 192 |

The relative gain is 31.84% over the starting ISBN count (+8.28 percentage points of catalogue coverage). The [durable review queue](../data/review/isbn-queue-384.csv) retains each addition or explicit hold and its source/reason. These exact priority groups are mutually exclusive: 138 dated physical references; 432 undated physical references; 33 digital links; 244 other dated references; 678 identity-first references. Text indicators overlap and must not be added as totals: 814 reasons mention edition/printing/medium, 390 insufficient identity, 135 possible collision, 127 older or missing identifier, 41 article/course/non-monograph, 63 source/access insufficiency. See the [reconciliation output](../logs/metadata/385_isbn_completion_summary.txt) and the reproducible `scripts/review/summarize_isbn_completion_385.py`.

## Closing audit

The preceding positive lot 384 identified one exact ISBN on a physical 2010 holding row: Brémaud, second fully revised edition, original source, publisher and national/institutional evidence. After that positive result:

- [A15: current holdings review](385_current_holdings_audit.md) independently reviewed the original current jury 2026 physical list (pages 153–187), IREMS annales/oral and CY holdings. 258 source references, 252 IDs across four sources; 209 strong, 32 ambiguous, 17 weak provisional row matches. 16 apparent qualifiers and full lexical comparison of 228 jury rows (13 potential lexical differences) did not establish a safe new identity. CY exact source cards (47 print, 27 ebook) and linked holds reconfirm mixed-support cases or previous collisions. No safe ISBN.
- [B15: archived HTML/XHTML structural review](385_html_structure_audit.md), distinct from link and PDF audits: 22 archives, 979 source references, 831 structural candidate matches after normalization and title-token/author overlap, 148 explicitly unmatched. All qualifier candidates were other entries/volumes, known collisions or already-documented uncertainty. No safe ISBN.

Earlier audited cohorts include all original CSV/imports, original citations and PDFs, malformed ISBNs, links/cover metadata, exact dated or physical holdings, institutional identifiers, historical Rennes/Lyon holdings, French/foreign publication metadata, archive reprints, and bibliography lines/continuations. A single title or similar author is not sufficient to choose an edition. A physical catalogue mention is not a license to copy an ISBN from a different printing or electronic manifestation. Cases with an equivalent identifier already on a different record remain untouched; resolving potential duplicate records is a separate task, not part of ISBN completion.

The remaining reservations are retained without forcing identifiers. A newly supplied copy's title page, colophon or barcode, a more precise inventory record, publisher edition statement or newly available authoritative record could justify reopening a particular HOLD. No further equivalent search loop is scheduled without new evidence.

## Verified preservation and deployment

Checkpoint 384's archive remains exactly `8164e7bd6ecbfcb81f8134705edd6e43893bce36c9f9447d732a26ce92ca5d23` (PostgreSQL 17). Latest source `07cc6ce69f4625d14c8ca0675ea23639467db01f`, manifest `83367ee6d9759bd696d964b01b8c3c53d646faf7`, deployment journal `16eb3f62f7af6d35be690041745a12da61a8ad09`. The preceding publication's PostgreSQL 17.12 tests, six expected refusals, 21 protected and 23 rollback fingerprints, independent restoration and export passed. The closing verifier exited 0 on all three origins. The exact deployed catalogue SHA-256 is `2cefadfee95d01d88e6e3fec47e58a13658bdde8a46aa8da1865df608cdac348`; graph SHA-256 `834cb0b575247598d8e2a091e26d709eb25448c2b209102696f995eaf8701c25`. The count remains 2,320 books, 3,221 source citations, 107 edges, 267 reachable pairs, depth 6, no cycles, 992 publication years, 360 editions, 2,256 classified subjects. No change to reader accounts or D1, historical `work` (`cecf5541f55ef061d5806270e51f69f30ef8f5b4`), existing tests, data migrations, dumps, projections or manifest is made by this documentation-only closing review.
