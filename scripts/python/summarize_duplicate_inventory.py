"""Summarize the output of audit_remaining_duplicates.sh in inventory mode."""
import re
import sys
from collections import defaultdict
from pathlib import Path


def main():
    graph = defaultdict(set)
    pairs = set()
    for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
        match = re.match(r"^\s*(\d+)\s*\|\s*(\d+)\s*\|", line)
        if match:
            a, b = sorted(map(int, match.groups()))
            pairs.add((a, b))
            graph[a].add(b)
            graph[b].add(a)
    report = Path(sys.argv[2]).read_text(encoding="utf-8")
    count = re.search(r"^\((\d+) rows?\)$", report, re.MULTILINE)
    if count is None:
        raise ValueError("Missing equivalent-ISBN row count")
    seen = set()
    groups = 0
    for start in graph:
        if start in seen:
            continue
        groups += 1
        pending = [start]
        while pending:
            node = pending.pop()
            if node not in seen:
                seen.add(node)
                pending.extend(graph[node] - seen)
    print(f"candidate_pairs={len(pairs)} candidate_groups={groups} "
          f"distinct_records={len(graph)} equivalent_isbn_pairs={int(count[1])}")


if __name__ == "__main__":
    main()
