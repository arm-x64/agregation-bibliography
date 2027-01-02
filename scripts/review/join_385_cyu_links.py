#!/usr/bin/env python3
import json,csv,unicodedata,re,collections
from pathlib import Path
rows=list(csv.DictReader(open('logs/metadata/385_current_holdings.tsv'),delimiter='\t'));cy=[r for r in rows if r['source'].startswith('cyu.libguides')];p=[json.loads(l) for l in open('logs/metadata/385_cyu_print.txt')];e=[json.loads(l) for l in open('logs/metadata/385_cyu_ebook.txt')];assert len(p)==47 and len(e)==27
# CSV source enumeration follows 47 print then 27 ebook cards; validate title by lexical overlap, retain uncertainty.
def norm(s):return set(re.findall('[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',s.casefold()) if not unicodedata.combining(c))))
out=[]
for r in cy:
 n=int(r['csv_row']);assert 1<=n<=74;z=(p+e)[n-1];t=norm(r['raw_title']);score=len(t&norm(z['title']))/max(1,len(t));out.append([r['id'],n,'print' if n<=47 else 'ebook',r['raw_title'],z['title'],z['catalogue'],z['cover'],f'{score:.2f}',r['prior_reason']])
with open('logs/metadata/385_cyu_hold_links.tsv','w') as f:w=csv.writer(f,delimiter='\t');w.writerow(['id','csv_row','section','raw_title','cover_alt','original_link','cover_path','title_recall','prior_reason']);w.writerows(out)
for r in out:print('|'.join(map(str,r)))
print('refs',len(out),'IDs',len({r[0] for r in out}),'title_recall_ge_0.8',sum(float(r[7])>=.8 for r in out))
