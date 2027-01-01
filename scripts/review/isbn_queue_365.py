#!/usr/bin/env python3
"""Append review 365 to durable 364 ledger, verify actual checkpoint 363."""
import csv, hashlib, json, sys
from pathlib import Path
from collections import Counter
from isbn_decisions_365 import REVIEWED
SHA="3871b126d5c41f4f5e8b35593fea595268873bfc074ead61c5d03894e94e7800"
def main():
    raw=Path(sys.argv[1]).read_bytes();assert hashlib.sha256(raw).hexdigest()==SHA
    data=json.loads(raw);assert data["version"]==363
    books={b["book_id"]:b for b in data["books"]}
    before={i for i,b in books.items() if b["isbn"] is None};assert len(before)==1584
    with open("data/review/isbn-queue-364.csv",encoding="utf-8") as f: queue=list(csv.DictReader(f));fields=list(queue[0])
    assert len(queue)==1717 and len({int(r["book_id"]) for r in queue})==1717
    p5=[int(r["book_id"]) for r in queue if r["priority"]=="5_IDENTITE" and r["status"]=="MENTION_HISTORIQUE_A_RELIRE"]
    assert len(p5)==54
    cohort=set(sorted(p5)[:54])
    assert len(cohort)==54 and cohort==REVIEWED.keys()
    assert REVIEWED.keys()<=before
    updated=[];ledger=[]; completed={f"AJOUT_{i}" for i in range(342,365)}
    for row in queue:
        i=int(row["book_id"]);old_status=row["status"];old_reason=row["reason"];old_evidence=row["evidence"]
        isbn=books[i]["isbn"] or ""
        if i in REVIEWED:
            status,new_isbn,reason,evidence=REVIEWED[i]
            assert status in {"HOLD_CONCRET","AJOUT_365"}
            assert (new_isbn is not None)==(status=="AJOUT_365")
            ledger.append(dict(book_id=i,review_date="2027-01-01",checkpoint=365,prior_status=old_status,status=status,proposed_isbn=new_isbn or "",reason=reason,evidence=evidence,prior_reason=old_reason,prior_evidence=old_evidence))
            row=dict(row,status=status,reason=reason,evidence=evidence,last_review_date="2027-01-01",last_review_checkpoint=365,prior_status=old_status,prior_reason=old_reason,prior_evidence=old_evidence,identified_isbn=new_isbn or "")
        elif i not in before:assert old_status in completed and isbn and row["identified_isbn"]==isbn
        updated.append(row)
    additions={i for i,(status,*_) in REVIEWED.items() if status=="AJOUT_365"}
    assert {int(r["book_id"]) for r in updated if r["status"] not in completed|{"AJOUT_365"}}==before-additions
    for path,rows,columns in [("data/review/isbn-queue-365.csv",updated,fields),("data/review/isbn-review-365.csv",ledger,list(ledger[0]))]:
        with open(path,"w",newline="",encoding="utf-8") as f:
            w=csv.DictWriter(f,fieldnames=columns,lineterminator="\n");w.writeheader();w.writerows(rows)
    print("New review:",len(ledger),Counter(r["status"] for r in ledger))
    print("All statuses:",Counter(r["status"] for r in updated))
    print("Remaining priority by unresolved status:",Counter((r["priority"],r["status"]) for r in updated if not r["status"].startswith("AJOUT_")))
if __name__=="__main__":main()
