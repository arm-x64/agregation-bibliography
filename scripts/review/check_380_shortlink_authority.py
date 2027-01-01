#!/usr/bin/env python3
"""Verify seven public shortlink destinations against catalogue and national ISBN authority."""
import json,urllib.request,xml.etree.ElementTree as ET,sys,hashlib,time,re
from pathlib import Path
raw=Path(sys.argv[1]).read_bytes();assert hashlib.sha256(raw).hexdigest()=="22ff5a82d3a45c6a639dd242fc678b16da33f6223f104f5c68c68af61cf69207"
books={b['book_id']:b for b in json.loads(raw)['books']}
def canon(s):
 s=''.join(c for c in s.upper() if c in '0123456789X')
 if len(s)==10:
  assert sum((10-i)*(10 if x=='X' else int(x)) for i,x in enumerate(s))%11==0
  s='978'+s[:9];s+=str((-sum((1 if i%2==0 else 3)*int(x) for i,x in enumerate(s)))%10)
 assert len(s)==13 and sum((1 if i%2==0 else 3)*int(x) for i,x in enumerate(s))%10==0
 return s
used={canon(b['isbn']):b['book_id'] for b in books.values() if b['isbn']}
for i,code in [(1094,'2340105684'),(1095,'2340105536'),(2387,'2100795562'),(2489,'2868834256'),(2493,'2807314376'),(2505,'2225827338'),(2513,'234003017X')]:
 code=canon(code);print(i,code,'occupied',used.get(code),'record',books[i],flush=True)
 if code in used:continue
 try:
  with urllib.request.urlopen('https://www.sudoc.fr/services/isbn2ppn/'+code,timeout=15) as f:r=ET.fromstring(f.read())
  ppns=[p.text for p in r.findall('.//ppn')];print(code,'PPN',ppns,flush=True)
  for ppn in ppns:
   with urllib.request.urlopen('https://www.sudoc.fr/'+ppn+'.xml',timeout=15) as f:x=ET.fromstring(f.read())
   for field in x.findall('.//{*}datafield'):
    tag=field.get('tag');content=' | '.join(f"{s.get('code')}={s.text}" for s in field if s.text)
    if tag in {'010','073','183','200','205','214','215','305','452','700','701','702'}:print(tag,content,flush=True)
 except Exception as e: print(type(e).__name__,e,flush=True)
 time.sleep(2)
