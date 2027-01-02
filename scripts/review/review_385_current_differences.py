#!/usr/bin/env python3
import csv,re,unicodedata,collections
from pathlib import Path
rows=list(csv.DictReader(open('logs/metadata/385_current_holdings.tsv'),delimiter='\t'))
def norm(s):return ' '.join(re.findall('[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',s.casefold()) if not unicodedata.combining(c))))
# Full textual difference vs transcription, not only ordinal regex. Stopwords, author/editor and count are excluded.
ignore=set('de des du d et l la le les un une en a au aux sur pour avec dans par from and the of to vol tome volume ex exemplaire exemplaires edition edition'.split())
counts=collections.Counter();out=[]
for r in rows:
 if not r['source'].startswith('agreg.org'):continue
 raw=set(norm(r['raw_fields']).split());ctx=norm(r['actual_block']);new=[x for x in ctx.split() if len(x)>=3 and x not in raw and x not in ignore and not x.isdigit()];new=list(dict.fromkeys(new));counts['jury_rows']+=1
 if new:counts['jury_new_words']+=1
 out.append([r['id'],r['pdf_page'],r['line'],r['status'],r['raw_fields'],r['actual_block'],' '.join(new),r['prior_reason']])
with open('logs/metadata/385_current_jury_differences.tsv','w') as f:w=csv.writer(f,delimiter='\t');w.writerow(['id','page','line','status','raw_fields','original_block','new_content_words','prior_reason']);w.writerows(out)
print(counts)
for r in out:
 if r[6]:print('|'.join(map(str,[r[0],r[1],r[2],r[3],r[6],r[4],r[7]])))
