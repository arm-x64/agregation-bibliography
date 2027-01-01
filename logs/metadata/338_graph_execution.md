# Checkpoint 338 — independent graph execution

Base: main 7c26dd9a4c16327e70c39624a4045141b42cdd3c; source archive 337 commit 07bd8229a41d74b8916c52f7d39a83a78c931628. Private test checkout; no push, production writes or archive export.

- 2027-01-01 16:22:25 UTC — `python3 scripts/review/roadmap_topological_338.py` exit 0. Saved full output in tmp/roadmap_topological_338.txt; diagram topic arrows and exact title nodes reviewed locally.
- 2027-01-01 16:23:11 UTC — `bash scripts/bash/restore_338_graph_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test338-graph` started, base 7c26dd9a4c16327e70c39624a4045141b42cdd3c.
- Success: PostgreSQL 17, 8 exact links, graph 107 (50 essential / 57 recommended), 267 reachable, depth 6; 22 protected fingerprints; 6 expected refusals; preview, undo, replay, study order, three cycle cases.
- 2027-01-01 16:23:39 UTC — validation exit 0. Reports retained in isolated scratch.
