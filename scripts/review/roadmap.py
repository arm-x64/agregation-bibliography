"""Shared helpers for inspecting the original Draw.io study roadmap."""
import re
from html import unescape
from pathlib import Path
from xml.etree import ElementTree

PREFIXES = {"H": "HZ-TQ83FuogPrPlQnaqr-", "X": "XHwMdBdWKg2Phqc04OuS-",
            "T": "TdLw2zF5TJnS2Xj7bHxv-", "Z": "ZpYR9GBJYjBJ57970Wno-",
            "W": "wSUD1_3KXSA2d0AoZhnN-"}


def load_graph():
    return ElementTree.parse(Path(__file__).resolve().parents[2] / "data/drawio/mathematics-roadmap.drawio")


def load_cells():
    return {cell.get("id"): cell for cell in load_graph().iter("mxCell")}


def full(key):
    return PREFIXES[key[0]] + key[1:]


def short(key):
    return next((k + key[len(v):] for k, v in PREFIXES.items() if key.startswith(v)), key)


def label(cell):
    return " ".join(unescape(re.sub("<[^>]+>", " ", cell.get("value", ""))).split())


def children(nodes, key):
    return (node for node in nodes.values() if node.get("parent") == full(key)
            and node.get("vertex") == "1")


def print_named_topics(nodes, topics, short_ids=False):
    for key, title in topics.items():
        topic = nodes[full(key)]
        if topic.get("value") != title or "swimlane" not in topic.get("style", ""):
            raise SystemExit(f"{key}: changed topic")
        print(key, title)
        for node in children(nodes, key):
            child_id = node.get("id")
            print("  ", short(child_id) if short_ids else child_id, label(node))
