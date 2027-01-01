#!/usr/bin/env python3
import urllib.request,xml.etree.ElementTree as ET
for ppn in ['193845849','284599417','248809377']:
 try:
  with urllib.request.urlopen('https://www.sudoc.fr/'+ppn+'.xml',timeout=18) as f: root=ET.fromstring(f.read())
  print('PPN',ppn)
  for field in root.findall('.//{*}datafield'):
   tag=field.get('tag')
   if tag in {'010','073','101','102','135','181','182','183','200','205','210','214','215','230','304','305','307','337','452','455','456','700','701','856'}: print(tag, ' | '.join(f"{s.get('code')}={s.text}" for s in field if s.text))
 except Exception as e: print(ppn,type(e).__name__,e)
