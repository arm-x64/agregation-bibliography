#!/usr/bin/env python3
import urllib.request,xml.etree.ElementTree as ET
for isbn in ['9782254850709','9782254857098']:
 try:
  with urllib.request.urlopen('https://www.sudoc.fr/services/isbn2ppn/'+isbn,timeout=12) as f:r=ET.fromstring(f.read())
  ppns=[p.text for p in r.findall('.//ppn')];print(isbn,ppns,flush=True)
  for ppn in ppns:
   with urllib.request.urlopen('https://www.sudoc.fr/'+ppn+'.xml',timeout=12) as f:x=ET.fromstring(f.read())
   for field in x.findall('.//{*}datafield'):
    if field.get('tag') in {'010','073','183','200','205','214','215','305','452'}:print(field.get('tag'),' | '.join(f"{s.get('code')}={s.text}" for s in field if s.text),flush=True)
 except Exception as e:print(isbn,type(e).__name__,e,flush=True)
