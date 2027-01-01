#!/usr/bin/env python3
"""Append review 361 to durable 360 ledger; keep previous checkpoint unchanged."""
import csv, hashlib, json, sys
from pathlib import Path
from collections import Counter
from isbn_decisions_361 import REVIEWED
SHA="f67854a46d6033457e78690bc9a2fbdaeeb04cc6464d748cbfecc118cecb9043"
def main():
    raw=Path(sys.argv[1]).read_bytes();assert hashlib.sha256(raw).hexdigest()==SHA
    data=json.loads(raw);assert data["version"]==360
    books={b["book_id"]:b for b in data["books"]}
    before={i for i,b in books.items() if b["isbn"] is None};assert len(before)==1593
    with open("data/review/isbn-queue-360.csv",encoding="utf-8") as f: queue=list(csv.DictReader(f));fields=list(queue[0])
    assert len(queue)==1717 and len({int(r["book_id"]) for r in queue})==1717
    pointers=[int(r["book_id"]) for r in queue if r["priority"]=="4_DATE" and r["status"]=="MENTION_HISTORIQUE_A_RELIRE"]
    p5=[int(r["book_id"]) for r in queue if r["priority"]=="5_IDENTITE" and r["status"]=="MENTION_HISTORIQUE_A_RELIRE"]
    assert len(pointers)==0 and len(p5)==274
    cohort=set(sorted(p5)[:55])
    assert len(cohort)==55 and cohort==REVIEWED.keys()
    assert REVIEWED.keys()<=before
    updated=[];ledger=[]; completed={f"AJOUT_{i}" for i in range(342,361)}
    for row in queue:
        i=int(row["book_id"]);old_status=row["status"];old_reason=row["reason"];old_evidence=row["evidence"]
        isbn=books[i]["isbn"] or ""
        if i in REVIEWED:
            status,new_isbn,reason,evidence=REVIEWED[i]
            assert status in {"HOLD_CONCRET","AJOUT_361"}
            assert (new_isbn is not None)==(status=="AJOUT_361")
            ledger.append(dict(book_id=i,review_date="2027-01-01",checkpoint=361,prior_status=old_status,status=status,proposed_isbn=new_isbn or "",reason=reason,evidence=evidence,prior_reason=old_reason,prior_evidence=old_evidence))
            row=dict(row,status=status,reason=reason,evidence=evidence,last_review_date="2027-01-01",last_review_checkpoint=361,prior_status=old_status,prior_reason=old_reason,prior_evidence=old_evidence,identified_isbn=new_isbn or "")
        elif i not in before:assert old_status in completed and isbn and row["identified_isbn"]==isbn
        updated.append(row)
    additions={i for i,(status,*_) in REVIEWED.items() if status=="AJOUT_361"}
    assert not additions, "Review-only: forbid any metadata changes"
    assert {int(r["book_id"]) for r in updated if r["status"] not in completed|{"AJOUT_361"}}==before-additions
    for path,rows,columns in [("data/review/isbn-queue-361.csv",updated,fields),("data/review/isbn-review-361.csv",ledger,list(ledger[0]))]:
        with open(path,"w",newline="",encoding="utf-8") as f:
            w=csv.DictWriter(f,fieldnames=columns,lineterminator="\n");w.writeheader();w.writerows(rows)
    print("New review:",len(ledger),Counter(r["status"] for r in ledger))
    print("All statuses:",Counter(r["status"] for r in updated))
    print("Remaining priority by unresolved status:",Counter((r["priority"],r["status"]) for r in updated if not r["status"].startswith("AJOUT_")))
if __name__=="__main__":main()
