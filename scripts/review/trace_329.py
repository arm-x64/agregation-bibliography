"""Trace just the four disputed cells from the first HTML export to the upstream tip."""
import base64
import csv
import html
import json
from pathlib import Path
import re
import subprocess
import sys
import urllib.parse
import xml.etree.ElementTree as ET
import zlib

TIP = "a87e66a4558e7031a0a1fe3f53ae15f953740242"
NAMES = {"Z50": "Rorres", "Z58": "Zill", "L4": "Myint", "L6": "Pinsky"}


def git(*args):
    return subprocess.check_output(["git", "-C", sys.argv[1], *args], text=True)


def inspect(xml):
    if 'data-mxgraph="' in xml:
        data = xml.split('data-mxgraph="', 1)[1].split('"', 1)[0]
        xml = json.loads(html.unescape(data))["xml"]
    result = {}
    for page in ET.fromstring(xml).iter("diagram"):
        model = page.find("mxGraphModel")
        if model is None:
            packed = base64.b64decode(page.text)
            model = ET.fromstring(urllib.parse.unquote(zlib.decompress(packed, -15).decode()))
        for cell in model.iter():
            value = cell.get("value", cell.get("label", ""))
            for key, name in NAMES.items():
                if name.lower() in value.lower() and (key != "Z58" or "wright" in value.lower()):
                    plain = html.unescape(re.sub("<[^>]+>", " ", value))
                    result.setdefault(key, []).append((cell.get("id"), cell.get("parent"),
                                                       " ".join(plain.split()), cell.get("link")))
    return result


previous = {}
count = 0
for line in git("log", "--reverse", "--format=%H %as", TIP, "--", "*.html", "*.drawio").splitlines():
    sha, date = line.split()
    for path in git("ls-tree", "--name-only", sha, "--", ".").splitlines():
        if path.endswith((".html", ".drawio")):
            current = inspect(git("show", f"{sha}:{path}"))
            count += 1
            for key in NAMES:
                if current.get(key) != previous.get(key):
                    print(sha, date, path, key, current.get(key))
            previous = current
print(count, "upstream snapshots")
local = inspect(Path("data/drawio/mathematics-roadmap.drawio").read_text(encoding="utf-8"))
with open("data/review/ouvrages-candidats-325.csv", encoding="utf-8-sig", newline="") as src:
    expected = {r["repere"]: [(r["id_drawio"], r["id_parent"],
                              r["titre_drawio"] + " " + r["auteurs_drawio"], None)]
                for r in csv.DictReader(src, delimiter=";") if r["repere"] in NAMES}
if previous != expected or local != expected or len(expected) != 4:
    raise ValueError((previous, local, expected))
print("Upstream, local and CSV agree on all four cells")
