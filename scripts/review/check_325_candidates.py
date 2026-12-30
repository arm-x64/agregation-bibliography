"""Read the pinned 324 custom archive without a database. Python 3.10+."""
import csv
import hashlib
import html
import re
import sys
import xml.etree.ElementTree as ET
import zlib
from collections import defaultdict
from pathlib import Path

archive = Path("dump/agregation-enriched-2310-324.dump")
raw = archive.read_bytes()
assert hashlib.sha256(raw).hexdigest() == "e198b803878417fe62ea8c7fc3b206d59ff8adb8ea4ff663ffb9a9ed88171453"
assert raw.startswith(b"PGDMP")
# This archive uses a zlib stream per COPY, split into length-prefixed blocks.
# Accept only complete streams with the expected row counts and table widths.
def read_table(start):
    pos = start - 5
    decoder = zlib.decompressobj()
    data = bytearray()
    while 0 <= pos <= len(raw)-5 and raw[pos] == 0:
        n = int.from_bytes(raw[pos+1:pos+5], "little")
        if not n:
            break
        if n > 65536 or pos+5+n > len(raw):
            return
        data.extend(decoder.decompress(raw[pos+5:pos+5+n]))
        pos += 5+n
    if decoder.eof and not decoder.unused_data:
        return [[v if v != r"\N" else "" for v in line.split("\t")]
                for line in data.decode().split("\n") if line and line != r"\."]

tables = {}
for offset in re.finditer(rb"\x78[\x01\x5e\x9c\xda]", raw):
    try:
        table = read_table(offset.start())
    except (zlib.error, UnicodeError):
        continue
    if table and len(table) in (2310,1203,3865):
        assert len(table) not in tables
        tables[len(table)] = table
print("SHA-256 OK. COPY:", [(n,len(t[0])) for n,t in tables.items()])
for n, width in [(2310,15),(1203,5),(3865,3)]:
    assert all(len(r) == width for r in tables[n])
names = {r[0]:" ".join(filter(None,r[1:4])) for r in tables[1203]}
by_book = defaultdict(list)
for bid, aid, pos in tables[3865]:
    by_book[bid].append((int(pos),names[aid]))
assert len(names) == 1203 and len(set(r[0] for r in tables[2310])) == 2310
sql = Path("sql/diagnostics/review_325_editions.sql").read_text()
a_pattern, t_pattern = [re.compile(s.replace(r"\m",r"\b").replace(r"\M",r"\b"),re.I)
                        for s in re.findall(r"~\* '([^']+)'",sql)]
direct = re.compile(r"\b(anton|rorres|strang|lay|mc[ -]?donald|boyce|di[ -]?prima|snider|saff|nagle|zill|wright|farlow|strauss|myint|deba?nath|pinsky)\b",re.I)
variants = re.compile(r"linear algebra|differential equations?|boundary[ -]value|alg.bre lin.aire et (ses )?applications|probl.mes aux limites",re.I)
selected, isbns = [], set()
for row in tables[2310]:
    bid, title, sub, unresolved = row[:4]
    credit = "; ".join(name for _,name in sorted(by_book[bid]))
    if credit:
        credit += (" et al." if row[12] == "t" else "") + ("; "+unresolved if unresolved else "")
    else:
        credit = row[13] or unresolved
    label = (title+" "+sub).strip()
    if a_pattern.search(credit) or t_pattern.search(label):
        selected.append(bid)
    if direct.search(credit) or variants.search(label) or bid == "788":
        print(bid, label, "|",credit, "|",row[4:10])
    isbns.add(re.sub("[^0-9X]","",row[9].upper()))
print("Python equivalent of review_325_editions.sql:",len(selected),"rows. 788 included:", "788" in selected)
assert len(selected) == 134 and "788" in selected
diagram = Path("data/drawio/mathematics-roadmap.drawio")
z,l = "ZpYR9GBJYjBJ57970Wno-", "xL-RMtT2ga-J8ltklIkg-"
parents = {z+"49",z+"54",l+"1"}
books = {}
for cell in ET.parse(diagram).iter("mxCell"):
    if cell.get("parent") in parents:
        key = cell.get("id")
        parts = re.split(r"<br\s*/?>",cell.get("value"))
        books[key] = [html.unescape(re.sub("<[^>]+>","",v)).strip() for v in parts[:2]]
print("Diagram:",len(books), "labels")
assert len(books) == 10
if len(sys.argv) > 1:
    with open(sys.argv[1],encoding="utf-8-sig",newline="") as stream:
        rows = list(csv.DictReader(stream,delimiter=";"))
    assert len(rows)==10 and {r["id_drawio"] for r in rows} == books.keys()
    assert len({r["isbn_13"] for r in rows}) == 10
    for r in rows:
        assert all(r.values()) and None not in r
        assert books[r["id_drawio"]] == [r["titre_drawio"],r["auteurs_drawio"]]
        a,b = r["isbn_10"],r["isbn_13"]
        assert re.fullmatch(r"\d{9}[\dX]",a) and re.fullmatch(r"978\d{10}",b)
        assert not sum((10-i)*int(x) if x!="X" else (10-i)*10 for i,x in enumerate(a))%11
        assert not sum(int(x)*(1+2*(i%2)) for i,x in enumerate(b))%10
        assert a[:9]==b[3:12] and {a,b}.isdisjoint(isbns)
        assert all(v.startswith("https://") for k,v in r.items() if k.startswith("source_"))
    print("CSV OK: 10 diagram records, 10 valid ISBN pairs, no exact ISBN in 2310 records.")
