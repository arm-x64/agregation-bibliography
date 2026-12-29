"""Inspect directed topic edges; title choices remain manually verified."""
from roadmap import load_cells, full, print_named_topics

cells = load_cells()
topics = {"H63":"Introduction to Real Analysis","H119":"Introduction to Numerical Analysis","H153":"Introduction to Mathematical Analysis","X133":"Introduction to Optimization Theory","X139":"Convex Optimization","Z117":"Introduction to Programming with Python","X188":"Introduction to Differential Geometry"}


def directed(edge):
    style=dict(part.split("=",1) for part in edge.get("style","").split(";") if "=" in part)
    start=style.get("startArrow","none") != "none"
    end=style.get("endArrow","classic") != "none"
    if start==end:
        return None
    source,target=edge.get("source"),edge.get("target")
    return (target,source) if start else (source,target)


for arrow, src, dst in [("H126","H63","H119"),("T1","H153","X133"),("X132","X133","X139"),("H125","Z117","H119"),("W106","X188","X133")]:
    edge=cells[full(arrow)]
    if edge.get("edge")!="1" or directed(edge)!=(full(src),full(dst)):
        raise SystemExit(f"{arrow}: unexpected arrow direction")
    print(arrow,src,"->",dst)
print_named_topics(cells, topics, short_ids=True)
