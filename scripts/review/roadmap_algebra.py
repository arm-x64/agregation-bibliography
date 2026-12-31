"""Check the four topic arrows used by 322 and list their original reading lists."""
import re
from html import unescape
from pathlib import Path
from xml.etree import ElementTree

root = Path(__file__).resolve().parents[2]
graph = ElementTree.parse(root / "data/drawio/mathematics-roadmap.drawio")
cells = {node.get("id"): node for node in graph.iter("mxCell")}
prefix = {"H": "HZ-TQ83FuogPrPlQnaqr-", "X": "XHwMdBdWKg2Phqc04OuS-"}
topics = ["H70", "H110", "H127", "X24", "X73"]


def full(key):
    return prefix[key[0]] + key[1:]


def label(cell):
    plain = unescape(re.sub("<[^>]+>", " ", cell.get("value", "")))
    return " ".join(plain.split())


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
    for node in cells.values():
        if node.get("parent") == full(key) and node.get("vertex") == "1":
            print("  ", node.get("id"), label(node))
