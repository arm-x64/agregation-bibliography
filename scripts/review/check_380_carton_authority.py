#!/usr/bin/env python3
import json,re,urllib.request,urllib.parse,xml.etree.ElementTree as ET
from pathlib import Path
isbn='9782311014006'; p=json.loads(Path('../catalogue379-root.json').read_text()); assert not any(re.sub(r'[^0-9X]','',str(b['isbn'])) in {isbn,'2311014005'} for b in p['books']); print('no literal/equivalent ISBN',isbn)
url='https://www.sudoc.fr/services/isbn2ppn/'+isbn
try:
 raw=urllib.request.urlopen(url,timeout=20).read(); print(url,raw.decode()); root=ET.fromstring(raw); ppns=[x.text for x in root.iter() if x.tag.rsplit('}',1)[-1]=='ppn'];print('PPNs',ppns)
 for ppn in ppns:
  if not ppn:continue
  url='https://www.sudoc.fr/'+ppn+'.xml'; r=ET.fromstring(urllib.request.urlopen(url,timeout=20).read()); print(url)
  for x in r.iter():
   if x.attrib.get('tag') in {'010','073','183','200','205','214','210','305','452','700','701'}: print(x.attrib.get('tag'), ' '.join((k.attrib.get('code','')+'='+str(k.text)) for k in x))
except Exception as e: print('SUDOC error',type(e).__name__,e)
