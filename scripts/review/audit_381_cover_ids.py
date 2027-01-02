#!/usr/bin/env python3
"""Read only archived cover image label metadata and detect checksummed ISBN candidates."""
import csv,json,hashlib,subprocess,re,sys,collections,concurrent.futures,os
from pathlib import Path
base=Path(sys.argv[1]);raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="89cd8680bd4fd3e6d5b00ed639446af9db9297e79a3b5c98881785d88ee096a9"
books=json.loads(raw)['books']
def canon(s):
 s=re.sub('[^0-9X]','',s.upper())
 if len(s)==10 and s[:9].isdigit() and sum((10-i)*(10 if x=='X' else int(x)) for i,x in enumerate(s))%11==0:
  s='978'+s[:9];s+=str((-sum((1 if i%2==0 else 3)*int(x) for i,x in enumerate(s)))%10)
 if len(s)==13 and s.isdigit() and s.startswith(('978','979')) and sum((1 if i%2==0 else 3)*int(x) for i,x in enumerate(s))%10==0:return s
 return None
used={canon(b['isbn']):(b['book_id'],b['title']) for b in books if b['isbn']}
pat=re.compile(r'(?<![A-Za-z0-9])(?:97[89](?:[- .]?\d){10}|\d(?:[- .]?\d){8}[- .]?[0-9Xx])(?![A-Za-z0-9])')
def scan(p):
 try:
  r=subprocess.run(['tesseract',str(p),'stdout','--psm','11'],capture_output=True,text=True,errors='replace',timeout=18,env={**os.environ,'OMP_THREAD_LIMIT':'1'})
  t=r.stdout;status=r.returncode
 except subprocess.TimeoutExpired:t='';status='timeout'
 candidates=[]
 for layer,s in [('filename',p.name),('OCR',t)]:
  for m in pat.finditer(s):
   code=canon(m.group());
   if code:candidates.append((layer,code,used.get(code,('',''))))
 return (str(p.relative_to(base)),status,sorted(set(candidates)))
images=[p for p in (base/'data/original/html').rglob('*') if p.is_file() and p.suffix.lower() in ('.jpg','.jpeg','.png','.webp')]
out=[];fail=[]
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
 for p,status,candidates in pool.map(scan,images):
  if status!=0:fail.append((p,status))
  for layer,code,(i,t) in candidates:out.append((p,layer,code,i,t))
with Path('logs/metadata/381_cover_ids.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t',lineterminator='\n');w.writerow(['path','layer','isbn13','occupied_book','occupied_title']);w.writerows(out)
print('images',len(images),'OCR failure',len(fail),'candidate occurrences',len(out),'distinct',len({x[2] for x in out}),'unoccupied codes',len({x[2] for x in out if not x[3]}))
for x in out:
 if not x[3]:print(' | '.join(map(str,x)))
for x in fail:print('OCR unavailable',x)
