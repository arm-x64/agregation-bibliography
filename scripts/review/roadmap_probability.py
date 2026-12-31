"""Check the topic path behind step 323. Reading choices remain editorial."""
from roadmap import load_cells, full, print_named_topics

cells = load_cells()
topics = {
    "H79": "Introduction to Combinatorics",
    "X78": "Introduction to Probability Theory",
    "X84": "Introduction to Mathematical Statistics",
    "X94": "Advanced Probability Theory",
    "X103": "Advanced Mathematical Statistics",
}

path = list(topics)
for arrow, start, end in zip(("X83", "X93", "X102", "X108"), path[:-1], path[1:], strict=True):
    edge = cells[full(arrow)]
    if (edge.get("edge"), edge.get("source"), edge.get("target")) != ("1", full(start), full(end)):
        raise SystemExit(f"{arrow}: unexpected topic arrow")
    print(arrow, start, "->", end)

print_named_topics(cells, topics)
