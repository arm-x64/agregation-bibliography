#!/usr/bin/env python3
import urllib.request,urllib.parse,xml.etree.ElementTree as ET,json,time
# Search bibliographic metadata only, without retrieving protected publications.
queries=[('bnf_isbn','bib.isbn all "9782100744763"'),('bnf_title','bib.title all "Programmation en Python pour les mathématiques" and bib.author all "Casamayou"'),('bnf_darracq','bib.title all "Analyse pour la licence" and bib.author all "Darracq"')]
for label,q in queries:
 url='https://catalogue.bnf.fr/api/SRU?'+urllib.parse.urlencode(dict(version='1.2',operation='searchRetrieve',query=q,recordSchema='dublincore',maximumRecords=15))
 try:
  with urllib.request.urlopen(url,timeout=18) as f: root=ET.fromstring(f.read())
  print(label,root.findtext('.//{*}numberOfRecords'))
  for rec in root.findall('.//{*}recordData'):
   print(' ; '.join(f'{x.tag.split("}")[-1]}={x.text}' for x in rec.iter() if x.text and x.tag.split('}')[-1] in ('title','creator','publisher','date','type','format','identifier')))
 except Exception as e:print(label,type(e).__name__,str(e))
 time.sleep(2)
for isbn in ['9782100744763','9782100744299','9782340102743','9782807330771']:
 url='https://www.sudoc.fr/services/isbn2ppn/'+isbn
 try:
  with urllib.request.urlopen(url,timeout=15) as f: print('SUDOC',isbn,f.read().decode()[:2500])
 except Exception as e: print('SUDOC',isbn,type(e).__name__,str(e))
 time.sleep(1)
