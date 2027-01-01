#!/usr/bin/env python3
"""Check new Masson catalogue lead against original Dunod citation and global ISBNs."""
import urllib.request,xml.etree.ElementTree as ET,json,time,sys
from pathlib import Path
books=json.loads(Path(sys.argv[1]).read_text())['books']
for isbn in ['9782225810305','9781492940685']:
 print('ISBN',isbn,'current',[(b['book_id'],b['title'],b['isbn']) for b in books if b['isbn'] in (isbn,{'9782225810305':'2225810303','9781492940685':'1492940682'}[isbn])],flush=True)
 try:
  with urllib.request.urlopen('https://www.sudoc.fr/services/isbn2ppn/'+isbn,timeout=12) as f:r=ET.fromstring(f.read())
  ppns=[p.text for p in r.findall('.//ppn')];print(isbn,'PPN',ppns,flush=True)
  for ppn in ppns:
   with urllib.request.urlopen('https://www.sudoc.fr/'+ppn+'.xml',timeout=12) as f:x=ET.fromstring(f.read())
   for field in x.findall('.//{*}datafield'):
    if field.get('tag') in {'010','073','183','200','205','214','215','305','452'}:print(field.get('tag'),' | '.join(f"{s.get('code')}={s.text}" for s in field if s.text),flush=True)
 except Exception as e:print(isbn,type(e).__name__,e,flush=True)
 time.sleep(2)
