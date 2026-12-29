# Third code reduction assessment and optimization — 2026-12-29

Baseline: `bf744565b9bba5ec25101969ab3e64f37918958d` (verified live `work`). The preceding two passes removed 323 production lines and 42,067 bytes. The new objective is at least 50% fewer lines without modifying the existing tests, data, historical migrations or reproducible entry points. This assessment preserves those constraints rather than compressing formatting, deleting old functions or moving code into uncounted files.

## Inventory and realistic ceiling

Count physical lines in tracked `scripts/` and `sql/` using `git grep -c -e '^' <revision> -- scripts sql`; use `git ls-tree -r -l <revision> -- scripts sql` for byte counts. As in the preceding passes, exclude `scripts/tests/`, `scripts/tmp/`, standalone named test runners (`test*`, `restore_NNN_test.sh`), and the previous task-only verification records `scripts/review/compare_*.sh`, `code_reduction_overview_fixture.sql`. The original production-source denominator is **22,058 lines**.

| Source category | Lines |
|---|---:|
| `sql/data/` historical corrections, templates and evidence guards | 10,269 |
| `sql/migrations/` historical schema migrations | 255 |
| Bash scripts | 1,045 |
| PowerShell scripts | 291 |
| Python scripts | 1,969 |
| Review scripts | 1,215 |
| Core top-level SQL schema, loader and validation | 933 |
| SQL diagnostics | 4,970 |
| Miscellaneous SQL | 1,111 |
| **Total** | **22,058** |

Exclude the historical `sql/data/` and `sql/migrations/` trees, existing `verify*`, `check*`, `test*`, fingerprint scripts, failed historical `attempts/` and `sql/10_validate_database.sql`. This second denominator consists of **7,096 mutable lines in 344 files**. The preserved source floor is 14,962 lines (10,524 historical SQL + 4,438 protected verification/attempts). Thus half of the original 22,058-line baseline (11,029) is below the immutable floor, even if *every* mutable line were removed. The target cannot be reached without relaxing the preservation constraints. The archives themselves retain their SHA-256 files, and historical SQL replay depends on guards, sequence state and fixed reference fingerprints; no migration is rewritten here.

| Mutable category | Lines |
|---|---:|
| Bash | 1,011 |
| PowerShell | 264 |
| Python | 1,600 |
| Review scripts | 1,123 |
| Core SQL schema and loader (validation excluded) | 827 |
| Read-only diagnostics | 1,260 |
| Miscellaneous SQL | 1,011 |
| **Mutable total** | **7,096** |

Even within this scope, a 50% reduction requires eliminating 3,548 lines. There are 6,481 nonblank lines and 4,716 distinct trimmed nonblank lines. Hypothetically deleting every repeated line and every blank would save only 2,380 lines (33.5%), and many such repetitions are required syntax, independently callable entry points, transaction boundaries or query data. This is an illustrative literal-deduplication ceiling, not a proof against algorithmic redesign. The remaining large files implement distinct CSV import/repair, normalized matching, conservative merge guards, historical author/source audits, unique schema/data constraints and specific reports. Combining these by changing semantics is not an optimization.

The first two passes already factored the major identical query and launcher families. The 49 shared merge-report wrappers and Bash launchers are now small, intentionally explicit callable files. The remaining parameterized metadata reports historically use the single-user SQL runner, which supports relative `\\ir`, `\\copy`, and `ON_ERROR_STOP`, but not generic psql variable substitution. Extending it just to factor 2–7-line reports would add a parser and matching wrappers, with limited or negative line savings and raw-SQL interpolation risk. The historical Windows and Docker paths cannot be verified end to end on this Linux sandbox; do not merge or delete them solely to hit a numerical target. No additional generic abstraction was introduced.

## Concrete algorithmic optimization

`scripts/python/author_cross_check.py` previously scanned all books for every accepted author review row; it now reads the ordered batches into a last-decision-wins index and updates each original row once. This preserves order, repeated IDs and the `?` deferral rule. For 2,509 baseline books and 2,509 review lines it replaces a potentially quadratic nested scan with linear work. Cache repeated surname parsing (pure function on strings), and remove the initials dictionary and helper that were computed but not used by any report or external entry point. The classification still uses the original normalized first-name set. Production source 137 → 130 lines (−7, −5.1%), 5,760 → 5,539 bytes (−221, −3.8%). New total **22,051 production lines**, **7,089 mutable**. The cumulative three passes remove 330 production lines and 42,288 bytes compared with the first-pass baseline.

## Verification

- 2026-12-29, around 10:14 UTC — initial `git apply --recount /tmp/bib-code-pass3/author.patch` did not match the source context (exit 1, no changes); exact edits subsequently applied and checked with `git diff`. The external `/usr/bin/time` command was unavailable (exit 127), so used the Bash `time` builtin. Repository source was always the saved baseline/candidate script, not an ephemeral copy.
- `python3 ../bib-code-reduction-pass2/scripts/python/author_cross_check.py /tmp/bib-code-pass3/before` and `python3 scripts/python/author_cross_check.py /tmp/bib-code-pass3/after`: SUCCESS, Python 3.12.16; `diff -ru` of all three TSV reports and `cmp` stdout matched exactly. Baseline checkout tree was verified against the live baseline tree. The report still has 942 SINGLE, 48 INITIALS_DIFFER, 29 FORM_ONLY, 9 FIRSTNAME_VARIANTS, 727 coauthor-gap and 49 odd-string rows. One local elapsed observation 0.504 → 0.149 seconds (not a statistical benchmark).
- Repeated with the declared Python 3.14.11: `/tmp/bib-code-pass3/venv314/bin/python ../bib-code-reduction-pass2/scripts/python/author_cross_check.py /tmp/bib-code-pass3/before314` and `/tmp/bib-code-pass3/venv314/bin/python scripts/python/author_cross_check.py /tmp/bib-code-pass3/after314`: SUCCESS, exact TSV and stdout parity again. One timing observation 0.541 → 0.112 s.
- `bash scripts/bash/restore_324_test.sh /tmp/bib-code-pass3/pg17/root/usr/lib/postgresql/17/bin /tmp/bib-code-pass3/final324 --export`: SUCCESS (exit 0), PostgreSQL 17.12. 2,310 notices, 22 dependencies, 53 reachable pairs, depth 5, zero cycles; eleven expected refusals, four rollback points, 22 preserved non-dependency fingerprints and all 23 published/restored logical fingerprints match. The private rebuilt archive is not published. Published SHA-256 e198b803878417fe62ea8c7fc3b206d59ff8adb8ea4ff663ffb9a9ed88171453 verified.
- `/tmp/bib-code-pass3/venv314/bin/python -m unittest discover -s scripts/python -p 'test_*.py' -v`: seven original tests pass (pinned psycopg 3.3.10). `NODE_PATH=/tmp/bib-code-pass3/node-test/node_modules node scripts/tests/newmegamaths_year.cjs`: SUCCESS (PGlite 0.6.4). `/tmp/bib-code-pass3/venv314/bin/python scripts/review/check_readme_guide_links.py`: SUCCESS, 140 links, four replay anchors, both restore procedures. The unchanged standalone 321–323 dependency suites passed during the immediately preceding refactor; the 324 suite exercised the combined migrations here. PowerShell schema test unavailable (`pwsh` not installed), unchanged.
- `git diff --exit-code bf74456 -- scripts/tests ':(glob)**/*test*' ':(glob)**/verify*' ':(glob)**/check*' sql/data sql/migrations data dump logs/execution_log.md`: exit 0. All existing tests, verification/check files, historical migrations, records, published archives, checksums and the historical aggregate are unchanged. Test outputs are private scratch files, not catalogue edits.
