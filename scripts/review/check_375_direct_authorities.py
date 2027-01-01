#!/usr/bin/env python3
import urllib.request,urllib.parse,xml.etree.ElementTree as ET,time
for isbn in ['9782100065318','9782100513789']:
 url='https://www.sudoc.fr/services/isbn2ppn/'+isbn
 try:
  with urllib.request.urlopen(url,timeout=12) as f:r=ET.fromstring(f.read())
  ppns=[p.text for p in r.findall('.//ppn')];print(isbn,'PPN',ppns,flush=True)
  for ppn in ppns:
   print('PPN',ppn,flush=True)
   with urllib.request.urlopen('https://www.sudoc.fr/'+ppn+'.xml',timeout=12) as f:x=ET.fromstring(f.read())
   for field in x.findall('.//{*}datafield'):
    if field.get('tag') in {'010','073','183','200','205','214','215','305','452','700','701','702'}:print(field.get('tag'),' | '.join(f"{s.get('code')}={s.text}" for s in field if s.text),flush=True)
 except Exception as e:print(isbn,type(e).__name__,e,flush=True)
 time.sleep(2)
for label,q in [('Legrand','bib.title all "Algorithmique parallèle" and bib.author all "Legrand"'),('Paugam','bib.title all "questions délicates en algèbre et géométrie" and bib.author all "Paugam"'),('Lesieur','bib.title all "Compléments d’algèbre linéaire" and bib.author all "Lesieur"'),('Quarteroni','bib.title all "Méthodes numériques" and bib.author all "Quarteroni"')]:
 url='https://catalogue.bnf.fr/api/SRU?'+urllib.parse.urlencode(dict(version='1.2',operation='searchRetrieve',query=q,recordSchema='dublincore',maximumRecords=15))
 try:
  with urllib.request.urlopen(url,timeout=12) as f:r=ET.fromstring(f.read())
  print(label,r.findtext('.//{*}numberOfRecords'),flush=True)
  for rec in r.findall('.//{*}recordData'):
   print(' ; '.join(f'{x.tag.split("}")[-1]}={x.text}' for x in rec.iter() if x.text and x.tag.split('}')[-1] in ('title','creator','publisher','date','type','format','identifier')),flush=True)
 except Exception as e:print(label,type(e).__name__,e,flush=True)
 time.sleep(2)
