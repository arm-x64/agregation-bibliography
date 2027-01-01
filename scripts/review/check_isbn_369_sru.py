#!/usr/bin/env python3
"""Read national catalogue metadata only, for exact titles under investigation."""
import urllib.request,urllib.parse,xml.etree.ElementTree as ET
ns={'s':'http://www.loc.gov/zing/srw/','dc':'http://purl.org/dc/elements/1.1/'}
for title,author in [('épreuve écrite algorithmique','Monicault'),('introduction science informatique','Dowek'),('fondements mathématiques informatique','Stern')]:
 q=f'bib.title all "{title}" and bib.author all "{author}"'
 url='https://catalogue.bnf.fr/api/SRU?'+urllib.parse.urlencode(dict(version='1.2',operation='searchRetrieve',query=q,recordSchema='dublincore',maximumRecords=30))
 print('\nQUERY',url,flush=True)
 try:
  root=ET.fromstring(urllib.request.urlopen(url,timeout=20).read())
  print('COUNT',root.findtext('.//s:numberOfRecords',namespaces=ns))
  for rec in root.findall('.//s:recordData',ns):
   for name in ['title','creator','publisher','date','type','format','identifier']:
    print(name,[v.text for v in rec.findall('.//dc:'+name,ns)])
 except Exception as e:print(type(e).__name__,e)
