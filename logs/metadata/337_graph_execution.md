# Checkpoint 337 — independent graph execution

Base: main 85004d6a8864a6aa0cef9232dd0ed66d02e72bb7; source archive 336 commit 072f8f277536a23bd1fa32ea6fcac5cca7165082. Private test checkout; no push, production writes or archive export.

- 2027-01-01 16:07:02 UTC — `python3 scripts/review/roadmap_functional_337.py` exit 0. Saved full output in tmp/roadmap_functional_337.txt; diagram topic arrows and exact title nodes reviewed locally.
- 2027-01-01 16:07:48 UTC — `bash scripts/bash/restore_337_graph_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test337-graph` started, base 85004d6a8864a6aa0cef9232dd0ed66d02e72bb7.
- Success: PostgreSQL 17, 12 exact links, graph 99 (46 essential / 53 recommended), 244 reachable, depth 6; 22 protected fingerprints; 6 expected refusals; preview, undo, replay, study order, three cycle cases.
- 2027-01-01 16:08:10 UTC — validation exit 0. Reports retained in isolated scratch.
