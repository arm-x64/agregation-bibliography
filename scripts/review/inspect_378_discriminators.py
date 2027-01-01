#!/usr/bin/env python3
"""B8: original citation rows with date, edition, volume, subtitle, format or author discriminators."""
import csv, collections, hashlib, re, json, unicodedata, sys
from pathlib import Path
base=Path(sys.argv[1])
raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="20debbe5da980dd43b411a0e98bc956c4fc10a8cfc126beaad35085f33329681"
c=json.loads(raw); books={b['book_id']:b for b in c['books']}
h={int(r['book_id']):r for r in csv.DictReader((base/'data/review/isbn-queue-377.csv').open()) if r['status']=='HOLD_CONCRET'}; assert len(h)==1536
assert all(not books[i]['isbn'] for i in h)
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',unicodedata.normalize("NFKD",s.casefold()).encode('ascii','ignore').decode()))
def clean(s):return ' '.join(s.split())
pats={
 'year':re.compile(r'(?<!\d)(?:18|19|20)\d{2}(?!\d)'),
 'edition':re.compile(r'\b(?:[1-9]\d?\s*(?:e|ème|eme|ère|ere|st|nd|rd|th|éme)?\s*(?:éd(?:ition)?\.?|ed(?:ition)?\.?|Auflage)|(?:première|seconde|deuxième|troisième|first|second|third|nouvelle|revised|updated)\s+(?:édition|edition|ed\.?))\b',re.I),
 'volume':re.compile(r'\b(?:tome|vol(?:ume)?|part(?:ie)?|livre|band)\.?\s*(?:[1-9]\d*|[IVXL]+)\b',re.I),
 'subtitle':re.compile(r'\S\s*[:–—]\s*\S'),
 'format':re.compile(r'\b(?:broché|relié|paperback|hardback|hardcover|ebook|e-book|PDF|DjVu|multimedia|CD-ROM|édition électronique|online)\b',re.I)}
refs=collections.defaultdict(list);missing=[]; out=[];counts=collections.Counter();flagged=collections.defaultdict(set)
for i,r in h.items():
 for ref in r['original_citations'].split('; '):
  name,_,n=ref.rpartition(':')
  if n.isdigit():refs[name].append((i,int(n)))
  elif ref:missing.append((i,ref,'unparsed'))
for name,rows in sorted(refs.items()):
 for folder in ('csv','csv_repaired'):
  p=base/'data'/folder/name
  if not p.exists():continue
  table=list(csv.reader(p.open(encoding='utf-8-sig',errors='replace')))
  hdr=[norm(x) for x in table[0]]
  for i,n in rows:
   if not 0<n<len(table):missing.append((i,f'{folder}/{name}:{n}','row not found'));continue
   r=h[i]; row=table[n]; d=dict(zip(hdr,row)); title=d.get('title','');author=d.get('author','');year=d.get('year','');edition=d.get('edition','');publisher=d.get('publisher','')
   fields={k:clean(v) for k,v in d.items() if v and k not in ('isbn','ean','subject','lessons','source url','reference key','url','link')}; joined=' | '.join(fields.values())
   flags=[];details=[]
   for k,x in pats.items():
    # Year is source bibliographic field or in title/edition, not URL, topic or lesson.
    scope=' | '.join([title,year,edition]) if k=='year' else (' | '.join([title,edition]) if k in ('subtitle','edition','volume') else joined)
    hits=[clean(m.group()) for m in x.finditer(scope)]
    if hits: flags.append(k);details.extend(f'{k}={m}' for m in hits);flagged[k].add(i)
   if publisher.strip(): flags.append('publisher');flagged['publisher'].add(i)
   if edition.strip() and 'edition' not in flags:flags.append('edition-field');flagged['edition-field'].add(i)
   if title and norm(title)!=norm(r['title']):flags.append('title-diff');flagged['title-diff'].add(i)
   if author and norm(author)!=norm(r['authors']):flags.append('author-diff');flagged['author-diff'].add(i)
   if flags:
    out.append((i,folder,name,n,','.join(flags),' | '.join(details),title,author,publisher,year,edition,r['title'],r['authors'],r['publication_year'],r['edition_label'],r['reason']))
   counts[folder]+=1
out.sort(key=lambda t:(t[0],t[1],t[2],t[3]))
with Path('logs/metadata/378_discriminator_screen.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['book_id','layer','file','row','flags','details','source_title','source_author','source_publisher','source_year','source_edition','normalized_title','normalized_author','normalized_year','normalized_edition','hold_reason']);w.writerows(out)
print('HOLD',len(h),'source refs',sum(map(len,refs.values())),'files',len(refs),'read',dict(counts),'missing',len(missing),'flagged rows',len(out),'distinct flagged IDs',len({x[0] for x in out}))
print('flag counts',[(k,len(v)) for k,v in sorted(flagged.items())]); print('missing',missing[:30]);print('priority',dict(collections.Counter(r['priority'] for r in h.values())))
# Focus source title additions and precise qualifiers not already represented in title/year/edition/reason.
for x in out:
 i,layer,filename,n,flags,detail,title,author,pub,year,edition,nt,na,ny,ne,why=x
 if 'title-diff' not in flags and not year and not edition:continue
 if 'title-diff' in flags and len(norm(title)) > len(norm(nt))+6 or year and year.strip()!=ny.strip() or edition and norm(edition)!=norm(ne):
  print(' | '.join(map(str,(i,layer,filename,n,flags,title,year,edition,nt,ny,ne,why[:240]))))
