#!/usr/bin/env python3
"""Match explicit record-number rows in historical review notes to non-ISBN authority IDs."""
import csv,collections,re,sys,hashlib,unicodedata
from pathlib import Path
base=Path(sys.argv[1]);p=base/'data/review/isbn-queue-378.csv'
assert hashlib.sha256(p.read_bytes()).hexdigest()=="138c69927c73c900679cebd4b00f81a65e153b23041a14c4b336c22b6c372ba5"
q={int(r['book_id']):r for r in csv.DictReader(p.open()) if r['status']=='HOLD_CONCRET'}; assert len(q)==1535
pats={
 'DOI':re.compile(r'(?<![a-z0-9])10\.\d{4,9}/[^\s,;|<>\]"\']+',re.I),
 'PPN':re.compile(r'(?:\bPPN\s*[:=]?\s*|sudoc\.fr/(?:[A-Za-z]+/)*)(\d{8}[\dX])\b',re.I),
 'BNF':re.compile(r'(?<!\w)(?:ark:/12148/)?(cb\d{8}[\da-z])\b',re.I),
 'OCLC':re.compile(r'(?:\bOCLC\s*(?:no\.?|number|#|:|=)?\s*|worldcat\.org/(?:oclc|title)/)(\d{5,12})\b',re.I),
 'LCCN':re.compile(r'(?:\bLCCN\s*[:=]?\s*|lccn\.loc\.gov/)([a-z]{0,3}\d{7,12})\b',re.I),
 'OLID':re.compile(r'\b(OL\d{3,10}[MW])\b',re.I),
 'DNB':re.compile(r'(?:d-nb\.info/|\bDNB\s*[:=]?\s*)(\d{8,11}[Xx]?)\b',re.I)}
def hits(s):return {(k,(m.group(1) if m.lastindex else m.group()).rstrip('.:)').lower()) for k,p in pats.items() for m in p.finditer(s)}
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',s.casefold()) if not unicodedata.combining(c))))
paths=list((base/'data/review/metadata').glob('*.md'))+list((base/'docs').glob('*_metadata.md'))+list((base/'docs').glob('*_authority_audit.md'))
out=[];cov=collections.Counter();new=[]
for file in sorted(set(paths)):
 for lineno,line in enumerate(file.read_text(errors='replace').splitlines(),1):
  codes=hits(line)
  if not codes:continue
  # Only explicit leading ID(s) in a table cell or bullet, never incidental numbered years/pages.
  m=re.match(r'^\s*\|\s*([\d, /;–-]+)\s*\|',line) or re.match(r'^\s*[-*]\s+(?:\*\*)?(?:IDs?\s*)?([\d,/; –-]+)(?=\s+|\*\*|:)',line)
  if not m:continue
  ids={int(i) for i in re.findall(r'\d+',m.group(1))}
  for i in ids&q.keys():
   r=q[i]; prior=hits(' '.join(r[x] for x in ('reason','evidence','prior_reason','prior_evidence')))
   ctx=norm(line); title=norm(r['title'])
   author=[norm(a.strip().split()[-1]) for a in r['authors'].split(';') if a.strip()]
   identity=(len(title)>7 and title in ctx) or any(len(a)>3 and re.search(r'\b'+re.escape(a)+r'\b',ctx) for a in author)
   for code in sorted(codes):
    entry=[i,str(file.relative_to(base)),lineno,code[0],code[1],code in prior,identity,r['title'],r['reason'],line[:900]]
    out.append(entry)
    if code not in prior and identity:new.append(entry)
   cov[i]+=1
with Path('logs/metadata/379_historical_identifiers.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['book_id','file','line','type','identifier','previously_in_ledger','title_or_author_in_context','title','hold_reason','historical_context']);w.writerows(out)
print('files',len(set(paths)),'IDs with explicit matching historical rows',len(cov),'identifier hits',len(out),'new vs current reason/evidence with identity context',len(new),'IDs',len({x[0] for x in new}))
for x in new:print(' | '.join(map(str,x)))
