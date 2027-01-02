#!/usr/bin/env python3
import urllib.request,xml.etree.ElementTree as ET,sys
for isbn in sys.argv[1:]:
 try:
  url='https://www.sudoc.fr/services/isbn2ppn/'+isbn;root=ET.fromstring(urllib.request.urlopen(url,timeout=12).read());ppns=[x.text for x in root.iter() if x.tag.rsplit('}',1)[-1]=='ppn'];print(isbn,'PPN',ppns,flush=True)
  for ppn in ppns:
   if not ppn:continue
   url='https://www.sudoc.fr/'+ppn+'.xml'; r=ET.fromstring(urllib.request.urlopen(url,timeout=12).read());print(url,flush=True)
   for x in r.iter():
    if x.attrib.get('tag') in {'010','073','183','200','205','214','210','305','452','700','701'}: print(x.attrib.get('tag'),' '.join((k.attrib.get('code','')+'='+str(k.text)) for k in x),flush=True)
 except Exception as e: print(isbn,'error',type(e).__name__,e,flush=True)
