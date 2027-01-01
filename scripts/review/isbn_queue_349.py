#!/usr/bin/env python3
"""Append review 349 to durable 348 ledger; keep previous checkpoint unchanged."""
import csv, hashlib, json, sys
from pathlib import Path
from collections import Counter
from isbn_decisions_349 import REVIEWED
SHA="003fb83120ca5a1b6f263a1c5c177595ef41ac05d96595bb7bf6a2911889811b"
def main():
    raw=Path(sys.argv[1]).read_bytes();assert hashlib.sha256(raw).hexdigest()==SHA
    data=json.loads(raw);assert data["version"]==348
    books={b["book_id"]:b for b in data["books"]}
    before={i for i,b in books.items() if b["isbn"] is None};assert len(before)==1641
    with open("data/review/isbn-queue-348.csv",encoding="utf-8") as f: queue=list(csv.DictReader(f));fields=list(queue[0])
    assert len(queue)==1717 and len({int(r["book_id"]) for r in queue})==1717
    a={int(r["book_id"]) for r in queue if r["priority"]=="2_PRINT_SANS_DATE" and r["status"]=="A_REVOIR" and "--N.csv" in r["original_citations"]}
    pointers=[int(r["book_id"]) for r in queue if r["priority"]=="2_PRINT_SANS_DATE" and r["status"]=="MENTION_HISTORIQUE_A_RELIRE"]
    cohort=a|set(sorted(pointers)[:25])|{740}
    assert len(a)==31 and len(cohort)==57 and cohort==REVIEWED.keys()
    assert REVIEWED.keys()<=before
    updated=[];ledger=[]; completed={f"AJOUT_{i}" for i in range(342,349)}
    for row in queue:
        i=int(row["book_id"]);old_status=row["status"];old_reason=row["reason"];old_evidence=row["evidence"]
        isbn=books[i]["isbn"] or ""
        if i in REVIEWED:
            status,new_isbn,reason,evidence=REVIEWED[i]
            assert status in {"HOLD_CONCRET","AJOUT_349"}
            assert (new_isbn is not None)==(status=="AJOUT_349")
            ledger.append(dict(book_id=i,review_date="2027-01-01",checkpoint=349,prior_status=old_status,status=status,proposed_isbn=new_isbn or "",reason=reason,evidence=evidence,prior_reason=old_reason,prior_evidence=old_evidence))
            row=dict(row,status=status,reason=reason,evidence=evidence,last_review_date="2027-01-01",last_review_checkpoint=349,prior_status=old_status,prior_reason=old_reason,prior_evidence=old_evidence,identified_isbn=new_isbn or "")
        elif i not in before:assert old_status in completed and isbn and row["identified_isbn"]==isbn
        updated.append(row)
    additions={i for i,(status,*_) in REVIEWED.items() if status=="AJOUT_349"}
    assert {int(r["book_id"]) for r in updated if r["status"] not in completed|{"AJOUT_349"}}==before-additions
    for path,rows,columns in [("data/review/isbn-queue-349.csv",updated,fields),("data/review/isbn-review-349.csv",ledger,list(ledger[0]))]:
        with open(path,"w",newline="",encoding="utf-8") as f:
            w=csv.DictWriter(f,fieldnames=columns,lineterminator="\n");w.writeheader();w.writerows(rows)
    print("New review:",len(ledger),Counter(r["status"] for r in ledger))
    print("All statuses:",Counter(r["status"] for r in updated))
    print("Remaining priority by unresolved status:",Counter((r["priority"],r["status"]) for r in updated if not r["status"].startswith("AJOUT_")))
if __name__=="__main__":main()
