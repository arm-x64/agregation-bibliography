import urllib.request,xml.etree.ElementTree as ET,json,re
from pathlib import Path
c=json.loads(Path('../catalogue374-root.json').read_text())
for b in c['books']:
 if 'QUARTERONI' in (b['authors'] or '').upper(): print('LOCAL',b['book_id'],b['title'],b['isbn'],b['publisher'])
for isbn in ['9782287597015','9788847004955','9788847004962']:
 try:
  with urllib.request.urlopen('https://www.sudoc.fr/services/isbn2ppn/'+isbn,timeout=12) as f:r=ET.fromstring(f.read())
  ppns=[p.text for p in r.findall('.//ppn')];print(isbn,'PPN',ppns,flush=True)
  for ppn in ppns:
   print('PPN',ppn,flush=True)
   with urllib.request.urlopen('https://www.sudoc.fr/'+ppn+'.xml',timeout=12) as f:x=ET.fromstring(f.read())
   for field in x.findall('.//{*}datafield'):
    if field.get('tag') in {'010','073','183','200','205','214','215','305','452','700','701','702'}: print(field.get('tag'),' | '.join(f"{s.get('code')}={s.text}" for s in field if s.text),flush=True)
 except Exception as e: print(isbn,type(e).__name__,e,flush=True)
