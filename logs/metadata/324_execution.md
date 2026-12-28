# Step 324 execution journal
- Local isolated checkout of work, starting at f2fd0c9d5a856a78e79ba37ba8f4b6a9a88f458a. No remote write. Historical log untouched, following the approved separate-log workflow.

- 2026-12-28T11:46:32Z: `python3 scripts/review/roadmap_numerical_optimization.py > ../bib-324-roadmap.txt` exit 0. Five displayed arrows checked; candidate extraction retained.

- 2026-12-28T11:46:41Z: `bash scripts/bash/restore_324_review.sh ../bib-pg17-20261224/root/usr/lib/postgresql/17/bin ../test-bib-324-review` exit 0. Output retained in review log; no live database.

- 2026-12-28T11:48:56Z: `bash scripts/bash/restore_324_test.sh ../bib-pg17-20261224/root/usr/lib/postgresql/17/bin ../test-bib-324-full` exit 1.

```text
agregation-enriched-2310-320.dump: OK
waiting for server to start.... done
server started
166 test-bib-324-full/editions.txt
psql:sql/data/324_apply.inc:35: ERROR:  324: missing or edited step 321, 322 or 323
psql:sql/data/324_apply.inc:35: ERROR:  324: missing or edited step 321, 322 or 323
34|4
psql:sql/data/324_apply.inc:35: ERROR:  324: missing or edited step 321, 322 or 323
psql:sql/data/324_apply.inc:35: ERROR:  324: catalogue or edition mismatch
psql:sql/data/324_apply.inc:35: ERROR:  324: catalogue or edition mismatch
waiting for server to shut down.... done
server stopped
```

- 2026-12-28T11:49:18Z: Reviewed failure from conflict fixture; exact local edition field for 1096 uses Pearson Éducation, not Pearson Education. Corrected guard to match unchanged catalogue; no metadata edit. First run and reports retained.

- 2026-12-28T11:49:40Z: `bash scripts/bash/restore_324_test.sh ../bib-pg17-20261224/root/usr/lib/postgresql/17/bin ../test-bib-324-full2` exit 0.

```text
agregation-enriched-2310-320.dump: OK
waiting for server to start.... done
server started
166 test-bib-324-full2/editions.txt
psql:sql/data/324_apply.inc:35: ERROR:  324: missing or edited step 321, 322 or 323
psql:sql/data/324_apply.inc:35: ERROR:  324: missing or edited step 321, 322 or 323
34|4
psql:sql/data/324_apply.inc:35: ERROR:  324: missing or edited step 321, 322 or 323
psql:sql/data/324_apply.inc:35: ERROR:  324: catalogue or edition mismatch
psql:sql/data/324_apply.inc:35: ERROR:  324: catalogue or edition mismatch
psql:sql/data/324_apply.inc:39: ERROR:  duplicate key value violates unique constraint "dependency_pkey"
psql:sql/data/324_apply.inc:35: ERROR:  324: inactive cycle protection
psql:sql/data/324_apply.inc:39: ERROR:  Dependency would create a cycle: book 2993 cannot depend on book 3007
53|5
2310|22|8|2288|3082|0
Mathematics|AVAILABLE|563
Mathematics|COUNT_UNKNOWN|1
Mathematics|MUST_BUY|1746
2310|22|8|2288|3082|0
psql:sql/data/324_apply.inc:39: ERROR:  duplicate key value violates unique constraint "dependency_pkey"
Protected fingerprints and all four rollback points OK
psql:sql/data/324_numerical_optimization_undo.sql:13: ERROR:  324: missing or edited dependency, undo cancelled
psql:sql/data/324_numerical_optimization_undo.sql:13: ERROR:  324: missing or edited dependency, undo cancelled
Unrelated row preserved, edited and incomplete batches protected
waiting for server to shut down.... done
server stopped
```

### Verification summary
- Final runner exit 0 on PostgreSQL 17.12. Baseline dump SHA-256 verified and all 23 initial fingerprints equal.
- 321–323 applied and their original cycle tests passed; the new 324 preview output exactly matched application output.
- Combined clean graph: 2,310 notices, 22 direct relations (8 essential and 14 recommended), 53 reachable pairs, longest path 5, no cycles. The global validation summary was `2310|22|8|2288|3082|0`.
- All 22 non-dependency fingerprints unchanged; 23/23 restored after each rollback point in sequence 324 → 323 → 322 → 321, and 23/23 unchanged by each preview/refusal against its corresponding baseline. All eleven expected failure runs returned psql status 3 with expected diagnostics. Self-link, cycle insertion and update across all four batches rejected; valid edge reversal accepted in the rollback-only fixture. Unrelated dependency preserved; altered and incomplete 324 rows blocked undo.
- Source titles, edition matches and skipped topics are documented in `docs/324_numerical_optimization.md`. Original dump, prior execution log, and previous migrations unchanged. No remote writes or execution.
