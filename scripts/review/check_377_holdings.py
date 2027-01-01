import urllib.request,xml.etree.ElementTree as ET
for ppn in ['09021434X','117667250']:
 url='https://www.sudoc.fr/services/multiwhere/'+ppn
 try:
  with urllib.request.urlopen(url,timeout=12) as f:r=ET.fromstring(f.read())
  results=[]
  for e in r.iter():
   if 'rcr' in e.tag.lower() or 'shortname' in e.tag.lower() or 'name' in e.tag.lower():
    if e.text and e.text.strip():results.append((e.tag,e.text.strip()))
  print(ppn,'records',len(results))
  for k,v in results:
   if any(x in v.lower() for x in ('rennes','cachan','saclay')):print(k,v)
 except Exception as e:print(ppn,type(e).__name__,e)
