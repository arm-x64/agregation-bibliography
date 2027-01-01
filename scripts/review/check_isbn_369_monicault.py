#!/usr/bin/env python3
"""Read national and university metadata (never retrieve book files)."""
import urllib.request,urllib.parse,xml.etree.ElementTree as ET,re
from html.parser import HTMLParser
ns={'s':'http://www.loc.gov/zing/srw/','dc':'http://purl.org/dc/elements/1.1/'}
class T(HTMLParser):
 def __init__(self):super().__init__();self.t=[]
 def handle_data(self,d):
  if d.strip():self.t.append(d.strip())
q='bib.isbn any "9782311003505"'
urls=[
 ('BNF','https://catalogue.bnf.fr/api/SRU?'+urllib.parse.urlencode(dict(version='1.2',operation='searchRetrieve',query=q,recordSchema='dublincore',maximumRecords=10))),
 ('SUDOC','https://www.sudoc.fr/services/isbn2ppn/9782311003505'),
 ('SETIF','https://catalogue-biblio.univ-setif.dz/opac-science/index.php?id=10572&lvl=notice_display')]
for label,url in urls:
 print(label,url,flush=True)
 try:
  with urllib.request.urlopen(urllib.request.Request(url,headers={'Accept':'text/html, application/xml'}),timeout=15) as r:payload=r.read(800000)
  if label=='BNF':
   root=ET.fromstring(payload)
   print('COUNT',root.findtext('.//s:numberOfRecords',namespaces=ns))
   for rec in root.findall('.//s:recordData',ns):
    for name in ['title','creator','publisher','date','type','format','identifier']:
     print(name,[v.text for v in rec.findall('.//dc:'+name,ns)])
  elif label=='SUDOC':print(payload.decode('utf-8','replace')[:4000])
  else:
   parser=T();parser.feed(payload.decode('utf-8','replace'))
   for i,x in enumerate(parser.t):
    if re.search(r'Monicault|ISBN|231100350|algorithmique|2013',x,re.I):print(' | '.join(parser.t[max(0,i-1):i+2])[:350])
 except Exception as e:print(type(e).__name__,e,flush=True)
