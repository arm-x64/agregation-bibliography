#!/usr/bin/env python3
"""Preserve original queue, append reviewed decisions and generate complete updated queue."""
import csv, hashlib, json, sys
from pathlib import Path
from collections import Counter
from isbn_decisions_343 import REVIEWED
SHA="ead091fabbe68a7f38dcb36228ae72607e69c52660fc26a36baf9acd0095ffb8"
def main():
    raw=Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest()==SHA
    data=json.loads(raw); assert data["version"]==342
    books={b["book_id"]:b for b in data["books"]}
    before={i for i,b in books.items() if b["isbn"] is None}
    assert len(before)==1693
    with open("data/review/isbn-queue-342.csv",encoding="utf-8") as f:
        queue=list(csv.DictReader(f)); fields=list(queue[0])
    assert len(queue)==1717 and len({int(r["book_id"]) for r in queue})==1717
    prior={int(r["book_id"]):r for r in queue}
    dated={i for i,row in prior.items() if row["priority"]=="1_PRINT_DATE" and row["status"] in {"A_REVOIR","MENTION_HISTORIQUE_A_RELIRE"}}
    assert len(dated)==71 and dated<=REVIEWED.keys()
    digital={i for i,row in prior.items() if row["priority"]=="3_NUMERIQUE_LIEN" and row["status"] in {"A_REVOIR","MENTION_HISTORIQUE_A_RELIRE"}}
    assert len(digital)==34 and digital<=REVIEWED.keys()
    assert REVIEWED.keys()==dated|digital
    assert REVIEWED.keys()<=before
    updated=[]; ledger=[]
    for row in queue:
        i=int(row["book_id"])
        old_status=row["status"]; old_reason=row["reason"]; old_evidence=row["evidence"]
        isbn=books[i]["isbn"] or ""
        date=""; checkpoint=""
        if i in REVIEWED:
            status, new_isbn,reason,evidence=REVIEWED[i]
            assert status in {"HOLD_CONCRET","AJOUT_343"}
            assert (new_isbn is not None)==(status=="AJOUT_343")
            date="2027-01-01"; checkpoint=343
            row=dict(row,status=status,reason=reason,evidence=evidence)
            isbn=new_isbn or isbn
            ledger.append(dict(book_id=i,review_date=date,checkpoint=343,prior_status=old_status,status=status,proposed_isbn=new_isbn or "",reason=reason,evidence=evidence,prior_reason=old_reason,prior_evidence=old_evidence))
        elif i not in before:
            assert old_status=="AJOUT_342" and isbn
            date="2027-01-01"; checkpoint=342
        elif old_status=="HOLD_CONCRET":
            date="2027-01-01"; checkpoint=342
        updated.append(dict(row,last_review_date=date,last_review_checkpoint=checkpoint,prior_status=old_status,prior_reason=old_reason,prior_evidence=old_evidence,identified_isbn=isbn))
    additions={i for i,(status,*_) in REVIEWED.items() if status=="AJOUT_343"}
    assert {int(r["book_id"]) for r in updated if r["status"] not in {"AJOUT_342","AJOUT_343"}}==before-additions
    for path,rows,columns in [
        ("data/review/isbn-queue-343.csv",updated,fields+["last_review_date","last_review_checkpoint","prior_status","prior_reason","prior_evidence","identified_isbn"]),
        ("data/review/isbn-review-343.csv",ledger,list(ledger[0]))]:
        with open(path,"w",newline="",encoding="utf-8") as f:
            w=csv.DictWriter(f,fieldnames=columns,lineterminator="\n"); w.writeheader(); w.writerows(rows)
    print("New review:",len(ledger),Counter(r["status"] for r in ledger))
    print("All statuses:",Counter(r["status"] for r in updated))
    print("Remaining priority by unresolved status:",
        Counter((r["priority"],r["status"]) for r in updated if r["status"] not in {"AJOUT_342","AJOUT_343"}))
if __name__=="__main__": main()
