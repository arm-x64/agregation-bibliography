# End-to-end editorial replay

Verification: 2026-12-20 15:07:02 UTC. Base commit: `d09d0dd`.

- Command: `bash scripts/bash/replay_editorial_review_offline.sh "$PG17_BIN" "$NEW_SCRATCH_DIR"`, where the first argument is the PostgreSQL 17 bin directory and the second must not yet exist.
- Environment: a fresh standalone PostgreSQL 17.12 test cluster, no network listener. Restored the repository's pre-link archive, replayed migration 006, review scripts 08–15 and the 12 fragment corrections, then verified author credit 599, previewed/applied and verified Delcourt, Arnaudiès–Fraysse, and Ramis in that order.
- SUCCESS. Catalog validation succeeded both before and after the editorial steps. Raw source content, holdings, and dependency fingerprints matched byte for byte. Final counts: 2,496 books, 3,082 original source rows, 3,211 book-to-source links, and 564 holdings.
