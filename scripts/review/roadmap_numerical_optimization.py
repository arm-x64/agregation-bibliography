"""Inspect directed topic edges; title choices remain manually verified."""
from pathlib import Path
from xml.etree import ElementTree
from html import unescape
import re
diagram = Path(__file__).resolve().parents[2] / "data/drawio/mathematics-roadmap.drawio"
cells = {c.get("id"): c for c in ElementTree.parse(diagram).iter("mxCell")}
prefixes = {"H":"HZ-TQ83FuogPrPlQnaqr-", "X":"XHwMdBdWKg2Phqc04OuS-", "T":"TdLw2zF5TJnS2Xj7bHxv-", "Z":"ZpYR9GBJYjBJ57970Wno-", "W":"wSUD1_3KXSA2d0AoZhnN-"}
def full(key):
    return prefixes[key[:1]] + key[1:]
def short(key):
    return next((k + key[len(v):] for k,v in prefixes.items() if key.startswith(v)), key)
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
for key,title in topics.items():
    c=cells[full(key)]
    if c.get("value")!=title or "swimlane" not in c.get("style",""):
        raise SystemExit(f"{key}: changed topic")
    print(key,title)
    for c in cells.values():
        if c.get("parent")==full(key) and c.get("vertex")=="1":
            print("  ",short(c.get("id"))," ".join(unescape(re.sub("<[^>]+>"," ",c.get("value",""))).split()))
