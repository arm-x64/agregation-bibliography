# Checkpoint 336 — independent graph execution

Base: main cedf81667b50c9102b1b1d25b17232578739190c; source archive 335 commit 9c581d9914f3bb9ae62df1d5cef265632584bec1. Private test checkout; no push, production writes or archive export.

- 2027-01-01 15:46:32 UTC — `python3 scripts/review/roadmap_stochastic_336.py` exit 0. Saved full output in tmp/roadmap_stochastic_336.txt; diagram topic arrows and exact title nodes reviewed locally.
- 2027-01-01 15:47:16 UTC — `bash scripts/bash/restore_336_graph_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test336-graph` started, base cedf81667b50c9102b1b1d25b17232578739190c.
- Success: PostgreSQL 17, 11 exact links, graph 87 (40 essential / 47 recommended), 209 reachable, depth 6; 22 protected fingerprints; 6 expected refusals; preview, undo, replay, study order, three cycle cases.
- 2027-01-01 15:47:41 UTC — validation exit 0. Reports retained in isolated scratch.
