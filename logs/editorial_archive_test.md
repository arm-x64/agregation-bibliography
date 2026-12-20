# Verified PostgreSQL 17 editorial archive

Base commit: `0781ed3`. PostgreSQL 17.12, corrected editorial test cluster.

- Native connection check: `bash scripts/bash/check_editorial_export_transport.sh "$PG17_BIN" "$REPLAY_CLUSTER" "$TRANSPORT_LOG"`. SUCCESS, loopback only and closed at exit.
- Export/restore command: `bash scripts/bash/export_verified_editorial_archive.sh "$PG17_BIN" "$REPLAY_CLUSTER" "$ARCHIVE_OUTPUT"`.
- First attempt: custom dump and restore succeeded, but the intermediate Arnaudiès–Fraysse assertion still expected pre-Ramis counts. No archive from that attempt was delivered. Added a final-stage check for the specific source links and retained the final catalog counts in the Ramis check.
- Second attempt: SUCCESS. Restored the custom archive into a separate PostgreSQL 17 database and ran the credit 599, Delcourt, final Arnaudiès–Fraysse, Ramis, and full catalog checks. Eight table fingerprints matched the export source exactly; final totals were 2,496 books, 3,082 original source rows, 3,211 source links, and 564 holdings records.
- Archive SHA-256: `e0fb661bc1efdaeff77deb5fdd20f4e3083d2562ece711ecb5e2364552266a3a`. The archive itself is not added to Git.
