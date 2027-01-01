import json,hashlib,re,collections
from pathlib import Path
raw=Path('../catalogue377-root.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='20debbe5da980dd43b411a0e98bc956c4fc10a8cfc126beaad35085f33329681'
books={b['book_id']:b for b in json.loads(raw)['books']}
def stem(s):
 s=re.sub('[^0-9X]','',str(s).upper())
 return '978'+s[:9] if len(s)==10 else s[:12] if len(s)==13 else None
occ=collections.defaultdict(list)
for i,b in books.items():
 if b['isbn']:occ[stem(b['isbn'])].append(i)
for i,n in [(318,'9781492940685')]:
 b=books[i];assert not b['isbn'] and not occ[stem(n)]
 author=b['authors'].split(';')[0].split()[-1].casefold()
 related=[(j,x['title'],x['isbn']) for j,x in books.items() if j!=i and x['authors'] and re.search(r'\b'+re.escape(author)+r'\b',x['authors'].casefold())]
 print(i,n,'title',b['title'],'publisher',b['publisher'],'collision',occ[stem(n)],'same author',related)
