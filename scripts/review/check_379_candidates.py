import json,hashlib,re,collections,unicodedata
from pathlib import Path
raw=Path('../catalogue378-root.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='ac27db219bb37a71b3514078ccaf1ee931792a9805a85bf5528000de483074e3'
books={b['book_id']:b for b in json.loads(raw)['books']}
def stem(s):
 s=re.sub('[^0-9X]','',str(s).upper())
 return '978'+s[:9] if len(s)==10 else s[:12] if len(s)==13 else None
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',str(s or '').casefold()) if not unicodedata.combining(c))))
occ=collections.defaultdict(list)
for i,b in books.items():
 if b['isbn']:occ[stem(b['isbn'])].append(i)
for i,n,topic in [(2199,'9782842251673','analyse 2'),(2203,'9782842251420','algebre 2')]:
 b=books[i];assert not b['isbn'] and not occ[stem(n)]
 related=[(j,x['title'],x['publication_year'],x['edition_label'],x['volume'],x['isbn']) for j,x in books.items() if j!=i and x['authors'] and 'francinou' in norm(x['authors']) and (topic in norm(x['title']+' '+str(x['volume'] or '')) or 'ora' in norm(x['title']))]
 print(i,n,'title',b['title'],'publisher',b['publisher'],'year',b['publication_year'],'collision',occ[stem(n)],'same author series',related)
