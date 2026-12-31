"""Check the four topic arrows used by 322 and list their original reading lists."""
from roadmap import load_cells, children, full, label

cells = load_cells()
topics = ["H70", "H110", "H127", "X24", "X73"]

for key, start, end in zip(["H115", "H132", "X34", "X76"], topics[:-1], topics[1:]):
    edge = cells[full(key)]
    if (edge.get("edge"), edge.get("source"), edge.get("target")) != ("1", full(start), full(end)):
        raise SystemExit(f"{key}: changed or missing topic arrow")
    print(key, label(cells[full(start)]), "->", label(cells[full(end)]))

for key in topics:
    topic = cells[full(key)]
    if topic.get("vertex") != "1" or "swimlane" not in topic.get("style", ""):
        raise SystemExit(f"{key}: expected a topic")
    print(key, label(topic))
    for node in children(cells, key):
        print("  ", node.get("id"), label(node))
