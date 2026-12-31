# 2026-12-29 08:24:41 UTC — Export and restore checkpoint 324

- Isolated PostgreSQL test, base 8aec3c01c374de80213cbfc8bfc17ed0ffa6d8ad. Command: `bash scripts/bash/export_metadata_checkpoint_324.sh /tmp/bib-code-pg17/root/usr/lib/postgresql/17/bin /tmp/bib-code-pg17/pass2-export324`. Private reports in /tmp/catalogue324.hgHk9wS9.
- pg_dump (PostgreSQL) 17.12 (Debian 17.12-0+deb13u1). `bash scripts/bash/restore_324_test.sh /tmp/bib-code-pg17/root/usr/lib/postgresql/17/bin /tmp/catalogue324.hgHk9wS9/test --export` uses dump/agregation-enriched-2310-320.dump, SQL steps 321–324, graph tests, validation, audits and fingerprints.
- Published archive restored in published324. Graph, audits and all 23 fingerprints matched. Verified SHA-256: e198b803878417fe62ea8c7fc3b206d59ff8adb8ea4ff663ffb9a9ed88171453  agregation-enriched-2310-324.dump
- 2026-12-29 08:25:15 UTC — SUCCESS (exit 0). Restored 2310 books, 22 edges, 53 reachable pairs, depth 5. All 23 fingerprints matched, 22 unchanged from 320. Eleven expected refusals and four undo checks passed. 9264aa57e9fe7c610418b3bce6a1ca478c19a21eb649eb4b96d6402897cba222  agregation-enriched-2310-324.dump
