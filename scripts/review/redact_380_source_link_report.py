#!/usr/bin/env python3
"""Public audit projection: remove tracking/session query parameters, retain link identity."""
import csv,re,urllib.parse
from pathlib import Path
src=Path('logs/metadata/380_source_links.tsv')
out=Path('logs/metadata/380_source_links_public.tsv')
def strip(s):return re.sub(r'(https?://[^\s?<>\]\)]+)\?[^\s<>\]\)]+',r'\1?[query omitted]',s)
with src.open() as inp,out.open('w') as f:
 r=csv.DictReader(inp,delimiter='\t');w=csv.DictWriter(f,fieldnames=r.fieldnames,delimiter='\t',lineterminator='\n');w.writeheader()
 for x in r:
  x['url']=x['url'].split('?')[0];x['context']=strip(x['context']).rstrip()
  w.writerow(x)
# The raw source contained an obsolete merchant SID/UID; do not copy it into new files.
s=out.read_text()
assert not re.search(r'[?&](?:SID|UID|OrderInSession)=',s,re.I)
print('public report',out,len(s),'characters; query strings stripped')
