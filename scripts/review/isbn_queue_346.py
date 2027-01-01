#!/usr/bin/env python3
"""Append review 346 to durable 345 ledger; keep previous checkpoint unchanged."""
import csv, hashlib, json, sys
from pathlib import Path
from collections import Counter
from isbn_decisions_346 import REVIEWED
SHA="59dbdc23873674f8e9f97cb3328161fa4470d52f10e87cc514c589d9972bd568"
def main():
    raw=Path(sys.argv[1]).read_bytes();assert hashlib.sha256(raw).hexdigest()==SHA
    data=json.loads(raw);assert data["version"]==345
    books={b["book_id"]:b for b in data["books"]}
    before={i for i,b in books.items() if b["isbn"] is None};assert len(before)==1657
    with open("data/review/isbn-queue-345.csv",encoding="utf-8") as f: queue=list(csv.DictReader(f));fields=list(queue[0])
    assert len(queue)==1717 and len({int(r["book_id"]) for r in queue})==1717
    cohort={int(r["book_id"]) for r in queue if r["priority"]=="2_PRINT_SANS_DATE" and r["status"]=="A_REVOIR" and ("--A.csv" in r["original_citations"] or "MALLE_LYON" in r["categories"] or ("--D.csv" in r["original_citations"] and 2642<=int(r["book_id"])<=2670))}
    assert len(cohort)==54 and cohort==REVIEWED.keys()
    assert REVIEWED.keys()<=before
    updated=[];ledger=[]; completed={f"AJOUT_{i}" for i in range(342,346)}
    for row in queue:
        i=int(row["book_id"]);old_status=row["status"];old_reason=row["reason"];old_evidence=row["evidence"]
        isbn=books[i]["isbn"] or ""
        if i in REVIEWED:
            status,new_isbn,reason,evidence=REVIEWED[i]
            assert status in {"HOLD_CONCRET","AJOUT_346"}
            assert (new_isbn is not None)==(status=="AJOUT_346")
            ledger.append(dict(book_id=i,review_date="2027-01-01",checkpoint=346,prior_status=old_status,status=status,proposed_isbn=new_isbn or "",reason=reason,evidence=evidence,prior_reason=old_reason,prior_evidence=old_evidence))
            row=dict(row,status=status,reason=reason,evidence=evidence,last_review_date="2027-01-01",last_review_checkpoint=346,prior_status=old_status,prior_reason=old_reason,prior_evidence=old_evidence,identified_isbn=new_isbn or "")
        elif i not in before:assert old_status in completed and isbn and row["identified_isbn"]==isbn
        updated.append(row)
    additions={i for i,(status,*_) in REVIEWED.items() if status=="AJOUT_346"}
    assert {int(r["book_id"]) for r in updated if r["status"] not in completed|{"AJOUT_346"}}==before-additions
    for path,rows,columns in [("data/review/isbn-queue-346.csv",updated,fields),("data/review/isbn-review-346.csv",ledger,list(ledger[0]))]:
        with open(path,"w",newline="",encoding="utf-8") as f:
            w=csv.DictWriter(f,fieldnames=columns,lineterminator="\n");w.writeheader();w.writerows(rows)
    print("New review:",len(ledger),Counter(r["status"] for r in ledger))
    print("All statuses:",Counter(r["status"] for r in updated))
    print("Remaining priority by unresolved status:",Counter((r["priority"],r["status"]) for r in updated if not r["status"].startswith("AJOUT_")))
if __name__=="__main__":main()
