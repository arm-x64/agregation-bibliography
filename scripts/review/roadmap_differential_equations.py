"""Check both topic arrows and print their child titles without inferring editions."""
from roadmap import PREFIXES, full, load_cells, print_named_topics

PREFIXES["L"] = "xL-RMtT2ga-J8ltklIkg-"
cells = load_cells()
for key, src, dst in [("Z59", "Z49", "Z54"), ("L5", "Z54", "L1")]:
    edge = cells[full(key)]
    style = dict(item.split("=", 1) for item in edge.get("style", "").split(";") if "=" in item)
    if (edge.get("edge") != "1" or edge.get("source") != full(src)
            or edge.get("target") != full(dst) or style.get("startArrow", "none") != "none"
            or style.get("endArrow", "classic") == "none"):
        raise SystemExit(f"{key}: changed endpoints or arrowheads")
    print(full(key), src, "->", dst)
print_named_topics(cells, {
    "Z49": "Introduction to Linear Algebra",
    "Z54": "Introduction to Differential Equations",
    "L1": "Introduction to Partial Differential Equations",
}, short_ids=True)
