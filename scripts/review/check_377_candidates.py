import csv,json,hashlib,re,collections
from pathlib import Path
raw=Path('../catalogue376-root.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='d249fbaf7d9fa227233e23d6764a9984743ba055b1928099b96034e8ddae6e24'
books={b['book_id']:b for b in json.loads(raw)['books']}
def stem(s):
 s=re.sub('[^0-9X]','',str(s).upper())
 return '978'+s[:9] if len(s)==10 else s[:12] if len(s)==13 else None
occ=collections.defaultdict(list)
for i,b in books.items():
 if b['isbn']:occ[stem(b['isbn'])].append(i)
for i,n in [(1822,'9782100511853'),(1872,'9782212116359')]:
 b=books[i];assert not b['isbn'] and not occ[stem(n)]
 author=b['authors'].split(';')[0].split()[-1].casefold()
 related=[(j,x['title'],x['isbn']) for j,x in books.items() if j!=i and x['authors'] and re.search(r'\b'+re.escape(author)+r'\b',x['authors'].casefold())]
 print(i,n,'title',b['title'],'publisher',b['publisher'],'collision',occ[stem(n)],'same author',related)
