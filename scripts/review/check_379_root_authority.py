#!/usr/bin/env python3
"""Independent national pair check for A9; no full-text retrieval."""
import json,urllib.request,xml.etree.ElementTree as ET,sys,hashlib,time
from pathlib import Path
raw=Path(sys.argv[1]).read_bytes();assert hashlib.sha256(raw).hexdigest()=="ac27db219bb37a71b3514078ccaf1ee931792a9805a85bf5528000de483074e3"
books={b['book_id']:b for b in json.loads(raw)['books']}
def canon(s):
 s=''.join(c for c in s.upper() if c in '0123456789X')
 if len(s)==10:
  s='978'+s[:9];s+=str((-sum((1 if i%2==0 else 3)*int(x) for i,x in enumerate(s)))%10)
 return s
used={canon(b['isbn']):b['book_id'] for b in books.values() if b['isbn']}
for i,code,ppn,year,n in [(2199,'9782842251673','174988559','2013','3'),(2203,'9782842251420','139939024','2009','2')]:
 assert books[i]['isbn'] is None and code not in used
 print(i,books[i],flush=True)
 with urllib.request.urlopen('https://www.sudoc.fr/services/isbn2ppn/'+code,timeout=15) as f:r=ET.fromstring(f.read())
 ppns=[p.text for p in r.findall('.//ppn')];print(code,'PPN',ppns,flush=True);assert ppn in ppns
 with urllib.request.urlopen('https://www.sudoc.fr/'+ppn+'.xml',timeout=15) as f:x=ET.fromstring(f.read())
 fields=[]
 for field in x.findall('.//{*}datafield'):
  tag=field.get('tag');content=' | '.join(f"{s.get('code')}={s.text}" for s in field if s.text)
  if tag in {'010','073','183','200','205','214','215','305','452','700','701'}:
   fields.append((tag,content));print(tag,content,flush=True)
 assert any(tag in ('010','073') and code==canon(text.split(' | ')[0][2:]) for tag,text in fields)
 assert any(tag=='205' and n in text for tag,text in fields) and any(tag=='214' and year in text for tag,text in fields)
 time.sleep(2)
