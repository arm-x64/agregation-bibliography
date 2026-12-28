"""Check the topic path behind step 323. Reading choices remain editorial."""
import re
from html import unescape
from pathlib import Path
from xml.etree import ElementTree

diagram = Path(__file__).resolve().parents[2] / "data/drawio/mathematics-roadmap.drawio"
cells = {cell.get("id"): cell for cell in ElementTree.parse(diagram).iter("mxCell")}
topics = {
    "H79": "Introduction to Combinatorics",
    "X78": "Introduction to Probability Theory",
    "X84": "Introduction to Mathematical Statistics",
    "X94": "Advanced Probability Theory",
    "X103": "Advanced Mathematical Statistics",
}


def full(key):
    prefix = {"H": "HZ-TQ83FuogPrPlQnaqr-", "X": "XHwMdBdWKg2Phqc04OuS-"}
    return prefix[key[0]] + key[1:]


path = list(topics)
for arrow, start, end in zip(("X83", "X93", "X102", "X108"), path[:-1], path[1:], strict=True):
    edge = cells[full(arrow)]
    if (edge.get("edge"), edge.get("source"), edge.get("target")) != ("1", full(start), full(end)):
        raise SystemExit(f"{arrow}: unexpected topic arrow")
    print(arrow, start, "->", end)

for key, title in topics.items():
    topic = cells[full(key)]
    if topic.get("value") != title or "swimlane" not in topic.get("style", ""):
        raise SystemExit(f"{key}: changed topic")
    print(key, title)
    for cell in cells.values():
        if cell.get("parent") == full(key) and cell.get("vertex") == "1":
            label = unescape(re.sub("<[^>]+>", " ", cell.get("value", "")))
            print("  ", cell.get("id"), " ".join(label.split()))
