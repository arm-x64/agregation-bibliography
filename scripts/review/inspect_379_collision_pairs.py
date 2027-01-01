#!/usr/bin/env python3
"""A9: pair-aware residual screen, retaining all original citations and no merges."""
import csv,json,hashlib,re,collections,unicodedata
from pathlib import Path
p=Path('data/review/isbn-queue-378.csv');assert hashlib.sha256(p.read_bytes()).hexdigest()=='138c69927c73c900679cebd4b00f81a65e153b23041a14c4b336c22b6c372ba5'
braw=Path('../catalogue378-root.json').read_bytes();assert hashlib.sha256(braw).hexdigest()=='ac27db219bb37a71b3514078ccaf1ee931792a9805a85bf5528000de483074e3'
d=json.loads(braw);books={b['book_id']:b for b in d['books']};h={int(r['book_id']):r for r in csv.DictReader(p.open()) if r['status']=='HOLD_CONCRET'};assert len(h)==1535
src=collections.defaultdict(list)
for s in d['sources']:src[int(s['book_id'])].append(f"{s['source_filename']}:{s['row']}")
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',str(s or '').casefold()) if not unicodedata.combining(c))))
def stem(s):
 s=re.sub('[^0-9X]','',str(s).upper())
 return '978'+s[:9] if len(s)==10 else s[:12] if len(s)==13 else None
occupied=collections.defaultdict(list)
for i,b in books.items():
 if b['isbn']:occupied[stem(b['isbn'])].append(i)
# Explicit IDs, plus same title+author exact normalized. Do not equate related author or vague titles.
by=collections.defaultdict(list)
for i,b in books.items():by[(norm(b['title']),norm(b['authors']))].append(i)
a8={int(r['book_id']):r['screen'] for r in csv.DictReader(Path('logs/metadata/378_publisher_screen.tsv').open(),delimiter='\t')}
hits=collections.defaultdict(set)
for r in csv.DictReader(Path('logs/metadata/375_candidate_occurrences.tsv').open(),delimiter='\t'):
 i=int(r['book_id']);s=stem(r['candidate'])
 if i in h and s:hits[i].add(r['candidate'])
rows=[];summary=[];ids=set()
for i,r in h.items():
 b=books[i];explicit={int(x) for x in re.findall(r'\b\d+\b',r['duplicate_candidates']) if int(x) in books and int(x)!=i}
 exact=set(by[(norm(b['title']),norm(b['authors']))])-{i}
 # Only numeric IDs explicitly following "notice/ISBN ... already" pattern, not dates/other numbers.
 known=set()
 for m in re.finditer(r'(?:déjà(?:\s+(?:sur|attribué[e]?\s+à|renseigné[e]?\s+sur))?|notice[s]?|distinct[e]?|autre[s]?)\s+(\d{1,4})\b',r['reason'],re.I):
  j=int(m.group(1))
  if j in books and j!=i and j not in range(1900,2028):known.add(j)
 peers=explicit|exact|known
 included=a8.get(i)=='collision_ou_doublon' or bool(peers)
 if not included:continue
 ids.add(i)
 flags=[]
 for j in sorted(peers):
  q=books[j]
  diffs=[k for k in ['publisher','publication_year','edition_label','volume','language'] if b[k] is not None and q[k] is not None and norm(b[k])!=norm(q[k])]
  flags.extend(diffs)
  rows.append(dict(book_id=i,peer=j,origin='+'.join(k for k,yes in [('declared',j in explicit),('exact_title_credits',j in exact),('textual_hint',j in known)] if yes),title=b['title'],peer_title=q['title'],authors=b['authors'],peer_authors=q['authors'],publisher=b['publisher'],peer_publisher=q['publisher'],year=b['publication_year'],peer_year=q['publication_year'],edition=b['edition_label'],peer_edition=q['edition_label'],volume=b['volume'],peer_volume=q['volume'],peer_isbn=q['isbn'],differences=';'.join(diffs),reason=r['reason'],evidence=r['evidence'],original_citations='; '.join(src[i]),peer_citations='; '.join(src[j])))
 alternatives=sorted(n for n in hits[i] if not occupied[stem(n)])
 summary.append(dict(book_id=i,title=b['title'],authors=b['authors'],publisher=b['publisher'],year=b['publication_year'],edition=b['edition_label'],volume=b['volume'],priority=r['priority'],peers=';'.join(map(str,sorted(peers))),explicit_count=len(explicit),exact_count=len(exact),peer_isbn_count=sum(bool(books[j]['isbn']) for j in peers),differences=';'.join(sorted(set(flags))),unused_prior_candidates=';'.join(alternatives),reason=r['reason'],evidence=r['evidence'],original_citations=r['original_citations']))
for fn,data in [('379_collision_pairs.tsv',rows),('379_collision_screen.tsv',summary)]:
 with Path('logs/metadata',fn).open('w') as f:
  w=csv.DictWriter(f,fieldnames=list(data[0]),delimiter='\t');w.writeheader();w.writerows(data)
print('all HOLD',len(h),'A8 collision',sum(a8.get(i)=='collision_ou_doublon' for i in h),'included',len(ids),'pairs',len(rows),'explicit pair IDs',sum(r['explicit_count']>0 for r in summary),'exact title/credit pairs IDs',sum(r['exact_count']>0 for r in summary),'with occupied peers',sum(r['peer_isbn_count']>0 for r in summary),'explicit differing metadata',sum(bool(r['differences']) for r in summary),'unused prior candidates',sum(bool(r['unused_prior_candidates']) for r in summary))
for r in summary:
 if r['unused_prior_candidates'] and r['differences']:print(' | '.join(str(r[k] or '') for k in ['book_id','title','authors','publisher','year','edition','volume','peers','differences','unused_prior_candidates','reason']))
