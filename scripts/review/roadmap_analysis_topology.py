"""Show the original topic arrows and child books for manual review (no SQL)."""
import re
from html import unescape
from pathlib import Path
from xml.etree import ElementTree

root = Path(__file__).resolve().parents[2]
graph = ElementTree.parse(root / "data/drawio/mathematics-roadmap.drawio")
vertices = {v.get("id"): v for v in graph.findall('.//mxCell[@vertex="1"]')}
edges = graph.findall('.//mxCell[@edge="1"]')


def label(key):
    if key not in vertices:
        return "?"
    return " ".join(unescape(re.sub("<[^>]+>", " ", vertices[key].get("value", ""))).split())


topics = {key for key, v in vertices.items() if "swimlane" in v.get("style", "")
          and re.search("analysis|topology", label(key), re.I)}
linked = [e for e in edges if e.get("source") in vertices and e.get("target") in vertices]
print(len(vertices), "vertices,", len(linked), "connections,", len(edges) - len(linked), "unbound")
for edge in linked:
    a, b = edge.get("source"), edge.get("target")
    if a in topics or b in topics:
        print(edge.get("id"), label(a), "->", label(b))
for key, node in vertices.items():
    if node.get("parent") in topics:
        print(label(node.get("parent")), key, label(key))
