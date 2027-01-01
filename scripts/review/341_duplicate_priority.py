#!/usr/bin/env python3
"""Prioritize the compatible pairs from the 340 projection, without implying identity."""
import csv, sys, unicodedata, hashlib
from pathlib import Path
src, target = map(Path, sys.argv[1:3])
def norm(s):
    return "".join(c for c in unicodedata.normalize("NFKD", s.casefold()) if c.isalnum())
raw=src.read_bytes()
rows=list(csv.DictReader(raw.decode("utf-8").splitlines()))
assert len(rows)==679
priority=[]
for row in rows:
    if row["status"]!="à expertiser (aucune fusion)":
        continue
    if row["a_year"] and row["a_year"]==row["b_year"] and row["a_publisher"] and norm(row["a_publisher"])==norm(row["b_publisher"]) and norm(row["a_volume"])==norm(row["b_volume"]):
        row["priority"] = "ISBN présent sur une seule notice" if bool(row["a_isbn"])!=bool(row["b_isbn"]) else "ISBN absent des deux"
        priority.append(row)
with target.open("w",encoding="utf-8",newline="") as out:
    w=csv.DictWriter(out,fieldnames=["priority"]+list(rows[0]),lineterminator="\n")
    w.writeheader()
    w.writerows(sorted(priority,key=lambda r:(r["priority"],int(r["a_id"]),int(r["b_id"]))))
print("hash rapport source",hashlib.sha256(raw).hexdigest())
print("paires prioritaires",len(priority),"un seul ISBN",sum(bool(r["a_isbn"])!=bool(r["b_isbn"]) for r in priority))
for row in priority:
    print(row["a_id"],row["b_id"],row["a_title"],row["a_year"],row["a_isbn"],row["b_isbn"],sep=" | ")
