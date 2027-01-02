#!/usr/bin/env python3
"""Independent national metadata check for 2224 and competing 1998 manifestation."""
import json,urllib.request,xml.etree.ElementTree as ET,sys,hashlib,time
from pathlib import Path
raw=Path(sys.argv[1]).read_bytes();assert hashlib.sha256(raw).hexdigest()=="89cd8680bd4fd3e6d5b00ed639446af9db9297e79a3b5c98881785d88ee096a9"
b=json.loads(raw)['books'];q={x['book_id']:x for x in b};assert q[2224]['isbn'] is None
print(q[2224],flush=True)
for code,ppn in [('9782705664251','055932150'),('9782705663827','045157154')]:
 s=''.join(c for c in code if c.isdigit());assert sum((1 if i%2==0 else 3)*int(x) for i,x in enumerate(s))%10==0
 assert not any(x['isbn']==code for x in b)
 with urllib.request.urlopen('https://www.sudoc.fr/services/isbn2ppn/'+code,timeout=15) as f:r=ET.fromstring(f.read())
 ppns=[p.text for p in r.findall('.//ppn')];print(code,ppns,flush=True);assert ppn in ppns
 with urllib.request.urlopen('https://www.sudoc.fr/'+ppn+'.xml',timeout=15) as f:x=ET.fromstring(f.read())
 for a in x.findall('.//{*}datafield'):
  if a.get('tag') in {'010','073','183','200','205','214','215','305','452','700','701'}:
   print(a.get('tag'),' | '.join(f"{z.get('code')}={z.text}" for z in a if z.text),flush=True)
 time.sleep(2)
