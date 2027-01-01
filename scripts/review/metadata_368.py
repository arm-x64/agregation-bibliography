#!/usr/bin/env python3
"""Regenerate the reviewed missing fields from verified checkpoint 366."""
import csv, hashlib, json, re, sys
from pathlib import Path
SHA = "1a8596eb788ed4b8e7a41c4ff34a0a58b0c05984e745f8a58d7a8cecee7685c0"
FIELDS = ["book_id","title","subtitle","authors","publisher","publication_year",
          "edition_label","volume","isbn","subject","proposed_isbn","proposed_publication_year",
          "proposed_edition_label","evidence"]
# Each value: newly supplied ISBN, year, edition label, or None to retain existing field; evidence.
from isbn_decisions_368 import REVIEWED
DECISIONS = {i:(isbn,None,None,reason+" ; "+evidence)
             for i,(status,isbn,reason,evidence) in REVIEWED.items()
             if status=="AJOUT_368"}

def body(value):
    clean = re.sub(r"[^0-9X]", "", (value or "").upper())
    return ("978"+clean[:9]) if len(clean)==10 else clean[:12] if len(clean)==13 else None
def valid13(value):
    return bool(re.fullmatch(r"97[89][0-9]{10}", value)) and sum(
        int(c)*(1 if i%2==0 else 3) for i,c in enumerate(value))%10==0
def main():
    raw=Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest()==SHA
    data=json.loads(raw)
    assert data['version']==366 and len(data['books'])==2320 and len(data['sources'])==3221
    assert sum(b['isbn'] is None for b in data['books'])==1581
    assert sum(b['publication_year'] is None for b in data['books'])==1328
    assert sum(b['edition_label'] is None for b in data['books'])==1960
    assert sum(b['subject'] is None for b in data['books'])==64
    books={b['book_id']:b for b in data['books']}
    used={body(b['isbn']) for b in books.values() if b['isbn'] is not None}
    rows=[]; counts=[0,0,0]
    for i,(isbn,year,edition,evidence) in sorted(DECISIONS.items()):
        b=books[i]
        assert b['subject'] and b['authors']
        assert (b['publisher'] is None) == (i in {1377,1565,1570})
        refs='; '.join(f"{r['source_filename']}:{r['row']}" for r in data['sources'] if r['book_id']==i)
        assert refs
        assert any(v is not None for v in (isbn,year,edition))
        proposed={}
        for n,(field,value) in enumerate(zip(['isbn','publication_year','edition_label'],(isbn,year,edition))):
            if value is not None:
                assert b[field] is None
                counts[n]+=1
                if field=='isbn':
                    assert valid13(value) and body(value) not in used
                    used.add(body(value))
            proposed['proposed_'+field]=b[field] if value is None else value
        rows.append(dict({k:b[k] for k in FIELDS[:10]},**proposed,evidence='Citation existante: '+refs+' ; '+evidence))
    with Path(sys.argv[2]).open('w',newline='',encoding='utf-8') as f:
        writer=csv.DictWriter(f,fieldnames=FIELDS,lineterminator='\n'); writer.writeheader(); writer.writerows(rows)
    canonical='\n'.join('\t'.join('' if r[k] is None else str(r[k]) for k in FIELDS) for r in rows).encode()
    print(len(rows),hashlib.sha256(canonical).hexdigest())
    print('ISBN:',counts[0],'year:',counts[1],'edition:',counts[2])
if __name__=='__main__': main()
